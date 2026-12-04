**Part 1 Documentation**
1. EC2 Instance Details
    - An ubuntu ami with the id ami-0b6d9d3d33ba97d99
    - instance type: Ubuntu
    - Volume Size: 30 gb
    - Security group configuration: it accepts inbounds on tcp 	
130.108.0.0/16 for wright state, tcp 76.35.75.170/32 for my home, and port 9000 for the webhook.
    - Security group configuration justification: The AWS instance needs to connect to the webhook's port of 9000, be accessible to me at my home and on campus.
2. Docker setuo
    - To install docker on the OS I put ``curl -fsSL https://get.docker.com -o get-docker.sh`` and ``sudo sh get-docker.sh`` in the template that built the stack so that the instance would automatically download docker upon being created.
    - To confirm docker was installed I would test with the command ``docker --version``
3. Testing on EC2 instance
    - to pull a container from the docker hub respository use the command ``sudo docker pull`` followed by the name of the container
    - To run a container from the pulled image use the command ``sudo docker run -d -p 80:80 --restart unless-stopped --name`` followed by the name you want to put on the container and then the name of the image.
    - To check that the container is running you can use the command ``docker container ls`` to view running containers
4. Scripting Container Application Refresh
    - The bash script I used starts by pulling the latest version of the image for the website, then stops and removes any running instance before running that instance with the new pulled version of the image.
    - To test that the script performed it's task successfully I would search the public ip of the AWS instance to see if it is running the current version of the image.
    - [Bash script file](deployment/script.sh)

**Part 2 Documentation**
1. Configuring a webhook Listener on EC2 Instance
    - To install adnanh's webook on the AWS ubuntu instance I used the command ``sudo apt-get install webhook``
    - To verify installation use the command ``webhook --version``
    - The webhook definition file will execute the script file when the github repository it is listening to receives a new tag version.
    - To verify that the definition file was loaded by the webhook you can try to run the webhook with ``sudo systemctl daemon-reload``, ``sudo systemctl enable webhook`` and then ``sudo systemctl start webhook`` and see if the script was run.
    - To verify that the webhook is receiving payloads that activate it you can use ``sudo journalctl -u webhook`` to check if the webhook is running the commands in the script.
    - [Webhook definition file](deployment/hooks.json)
2. Configure a webhook Service on EC2 Instance
    - The webhook service file is set to listen on port 9000 when the AWS instance is turned on.
    - To enable and start the webhook service one must use the commands ``sudo systemctl daemon-reload``, ``sudo systemctl enable webhook`` and then ``sudo systemctl start webhook``
    - To test the webhook service is triggering one could use testing values for secret  ``It's a Secret to Everybody`` and payload of ``Hello, World!``. 
    - [service file](deployment/webhook.service)

**Part 3 Documentation**
1. Configuring a GitHub Webhook
    - To enable github to send payloads to a webhook listener then you need to go webhooks in settings, and configure a webhook with the IP of the AWS, the webhook port, and the hook id specified in the file.
    - The event I chose to trigger the sending of the payload is a new tagged version of the repository being created. I chose this because a new tagged version is what will prompt the action to update the Dockerhub image of the website, so as soon as the image is updated the AWS will have that newest version automatically.
    - To verify a successful payload delivery one can use ``sudo journalctl -u webhook`` to view the recent actions taken by webhook and if it is doing the commands specified by the script file.
2. GitHub Webhooks vs. DockerHub Webhooks - contrast the two
    - On a github webhook the event that sends a payload can be any from a number of actions from a push to tag or a new branch. For Dockerhub webhooks they can only send on a push. 
    - 
    - I would use github webhooks because of the capability to only be used on tagged versions, so that when I push a new tag I know that that will be the current version of the website.

**Part 4 Documentation**
1.  Continuous Deployment Project Overview
    - The goal of this project is to create a repository that hosts a webhook that connected to an AWS instance that will host a dockerhub website image that is updated upon a specific event in the repository. 
    - Tools used in this project include Docker to host the website image that the AWS pulls to make a container with. github Actions to allow the repository to send the html an css files to be made into a dockerhub image. Github Webhooks to connect the AWS instance and the repository so that when a new version of the HTML and CSS files are made then the AWS instance will download a new version of the dockerhub image.
    - ![Diagram of the project](images/Project7-diagram.png)
2. Resources section
    - https://docs.github.com/en/webhooks/using-webhooks/validating-webhook-deliveries Guided on how to delivery webhook payloads.
    - https://github.com/adnanh/webhook/blob/master/docs/Hook-Rules.md Guided on how to properly make the hook file.
    - AI used to generate website html and css from prompt "Generate me 2 html files an a css file for a website themed around gaming laptops"

Testing and Proof
1. ![Instance and Security Group](images/testingP7-1.png)
2. ![Docker on the instance](images/testingP7-2.png)
3. ![Site from my image](images/testingP7-3.png)
4. ![Refresh script](images/testingP7-4.png)
5. ![Restart behavior ](images/testingP7-5.png)
6. ![Hooks loaded](images/testingP7-6.png)
7. ![Services active](images/testingP7-7.png)
8. ![Successful delivery on github](images/testingP7-8-1.png) ![webhook log entry for delivery](images/testingP7-8-2.png)
9. ![Negative test](images/testingP7-9.png)
10. ![Visible change on website](images/testingP7-10-1.png) ![Docker ps before and after pushing a new tagged version](images/testingP7-10-2.png)

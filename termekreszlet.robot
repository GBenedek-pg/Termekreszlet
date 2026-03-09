*** Settings ***
Library    Selenium2Library
Library    Collections
Resource    LoginKeywords.robot

*** Test Cases ***
Open product page by name
    Login with standard user
    Click Element    class:inventory_item_name 
    Sleep    4s
    Close Browser

Open product page by picture
    Login with standard user
    Click Element    class:inventory_item_img 
    Sleep    4s
    Close Browser

Verify product name
    Login with standard user
    Verify Product Name
     Sleep    4s     
    Close Browser
    
Verify product price
    Login with standard user
    Verify Product Price
     Sleep    4s
    Close Browser

Verify product detail
    Login with standard user
    Verify Product Detail
     Sleep    4s
    Close Browser

*** Keywords ***
Verify Product Name
     Wait Until Element Is Visible    ${FIRST_PRODUCT_NAME}    5s
    ${original_name}=    Get Text    ${FIRST_PRODUCT_NAME}
    
     Click Element    ${FIRST_PRODUCT_NAME}
    
     Wait Until Element Is Visible    ${DETAIL_PRODUCT_NAME}    5s
    ${clicked_name}=    Get Text     ${DETAIL_PRODUCT_NAME}
    
    Should Be Equal As Strings    ${original_name}    ${clicked_name}
  

Verify Product Price
    Wait Until Element Is Visible    ${FIRST_PRODUCT_PRICE}    5s
    ${original_price}=    Get Text    ${FIRST_PRODUCT_PRICE}
    
     Click Element    ${FIRST_PRODUCT_NAME}
    
     Wait Until Element Is Visible    ${DETAIL_PRODUCT_PRICE}   5s
    ${clicked_price}=    Get Text     ${DETAIL_PRODUCT_PRICE}
    
    Should Be Equal As Strings    ${original_price}    ${clicked_price}
  
Verify Product Detail 
     Click Element    ${FIRST_PRODUCT_NAME}
     Page Should Contain Element    ${DETAILS}

*** Variables ***
${FIRST_PRODUCT_NAME}    //*[@id="item_4_title_link"]/div
${DETAIL_PRODUCT_NAME}  //*[@id="inventory_item_container"]/div/div/div[2]/div[1]
     
${FIRST_PRODUCT_PRICE}    //*[@id="inventory_container"]/div/div[1]/div[2]/div[2]/div
${DETAIL_PRODUCT_PRICE}   //*[@id="inventory_item_container"]/div/div/div[2]/div[3]

${DETAILS}    //*[@id="inventory_item_container"]/div/div/div[2]/div[2]

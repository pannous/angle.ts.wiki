Wasp syntax is identical for data and code, which is executable data.

It is a general tree format which can express anything:

### html
```text
form{                                 
  //comment                          
  div{ class:"form-group"             
    label{ for:email                  
      "Email address:"                
    }
    input{ type:email id:email}     
  }
  button{ class:['btn' 'btn-info']  
    'Submit'                        
  }
}
```

### [[angle]] ast
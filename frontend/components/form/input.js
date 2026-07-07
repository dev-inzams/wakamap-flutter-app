import React from "react"
import { DatePicker, Form, TimePicker } from "antd"

const FormInput = (
    {
        value,
        name,
        label,
        hasFeedback,
        multiple,
        className,
        type = 'text',
        required = false,
        initialValue = '',
        rules = [],
        dependencies = [],
        isEmail,
        readOnly,
        onChange,
        placeholder,
        textArea = false,
        style,
        disabledDate,
        autoComplete,
        extra,
        disableInput = false,
        max = '',
        rows,
        cols,
    }
) => {
    let initRules = [
        { required: required, message: `Please provide ${label || 'a value'}` },
    ]
    if (isEmail === true) {
        initRules.push({type: 'email', message: 'Please enter a valid email address'})
    }
    return (
        <Form.Item
            name={name}
            className={className}
            label={label}
            dependencies={dependencies}
            initialValue={initialValue}
            rules={[...initRules, ...rules]}
            extra={extra}
            hasFeedback={hasFeedback}
        >
            {type === 'time' ? (
                <TimePicker format="hh:mm a" className="form-input" size={"large"} />
            ) : type === 'date' ?
                (
                    <DatePicker className="form-input" disabledDate={disabledDate} size={"large"} />
                ) : type === 'textArea' ? (<textarea rows={rows} cols={cols} readOnly={readOnly} onChange={onChange} placeholder={placeholder} className="form-input" />) : (
                    <input
                        value={value}
                        type={type}
                        multiple={multiple}
                        readOnly={readOnly}
                        onChange={onChange}
                        placeholder={placeholder}
                        style={style}
                        autoComplete={autoComplete}
                        className="form-input"
                        disabled={disableInput}

                    />
                )}

        </Form.Item>
    )
}
export default FormInput

export const HiddenFormItem = ({ name, initialValue = '' }) => {
    return (
        <Form.Item name={name} initialValue={initialValue} hidden>
            <input />
        </Form.Item>
    )
}

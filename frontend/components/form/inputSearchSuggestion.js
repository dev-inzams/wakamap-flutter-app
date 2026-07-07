import React, {useState} from 'react';
import {Form, Input} from "antd";

const InputSearchSuggestion = (
    {
        data = [],
        reload,
        label,
        name,
        className,
        placeholder,
        required,
        i18n,
        icon,
        iconSize,
        bordered,
        noStyle,
        extra,
        getSelectedData,
        fields = [{fieldName: '', gap: false}],
        form,
        color
    }
) => {
    const [isSelected, setSelected] = useState(false)

    return (
        <div className={'relative -space-y-4'}>
            <div className='flex'>
                {
                    icon &&
                    <icon className='mt-2 text-green-600' size={iconSize} />
                }
                <Form.Item
                    name={name}
                    className={className ? className : 'border-b-2 w-full'}
                    rules={[
                        {
                            required: required,
                            message: i18n ? i18n?.t(label+ ' is required!') : 'This field is required',
                        },
                    ]}
                >
                    <Input
                        placeholder={i18n ? i18n?.t(placeholder) : placeholder}
                        bordered={bordered}
                        noStyle={noStyle}
                        onChange={(e) => {
                            if(e?.target?.value?.length > 1) {
                                reload({search: e?.target?.value})
                                setSelected(pre => pre = false)
                            } else {
                                reload({search: undefined})
                                setSelected(pre => pre = false)
                            }
                        }}
                    />
                </Form.Item>
            </div>
            {
                extra &&
                <small className={'block ml-6 mb-3 italic text-[#99A3A4] font-semibold'}>{i18n ? i18n?.t(extra) : extra}</small>
            }
            {
                (data?.length > 0 && isSelected === false) &&
                <div className={'absolute top-14 ml-5 shadow-lg left-0 h-64 bg-white overflow-scroll z-20 rounded-md p-3 w-full'}>
                    <div className={'bg-gray-50 w-full rounded-md p-2'}>
                        <p className={'font-semibold text-teal-500 mb-3'}>Result Found: {data?.length || 0}</p>
                        <div className={'-space-y-1'}>
                            {
                                (data || [])?.map((item, i) => <div key={i}>
                                    <p
                                        className={`flex items-center ${ color ? color : "bg-teal-500"} bg-opacity-40 rounded-lg border px-2 py-1 font-normal cursor-pointer hover:bg-opacity-50`}
                                        onClick={() => {
                                            getSelectedData(item)
                                            setSelected(pre => pre = true)
                                        }}
                                    >
                                        {/* information that we want to display for select */}
                                        {
                                           fields?.map((field, i) => <span key={i} className={'mr-2'}>
                                               {
                                                   field?.fieldName === false ?
                                                       item[field?.fieldName]
                                                       :
                                                       item[field?.fieldName] + " - "
                                               }
                                           </span>)
                                        }
                                    </p>
                                </div>)
                            }
                        </div>
                    </div>
                </div>
            }
        </div>
    );
};

export default InputSearchSuggestion;
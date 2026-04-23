import { useForm } from '@inertiajs/react';

type PatientProfile = {
    first_name?: string;
    middle_name?: string;
    last_name?: string;
    sex?: string;
    birthdate?: string;
    mobile_number?: string;
    address_line?: string;
    city?: string;
    province?: string;
    emergency_contact_name?: string;
    emergency_contact_number?: string;
};

export default function Profile({ profile }: { profile: PatientProfile | null }) {
    const { data, setData, post } = useForm({
        first_name: profile?.first_name || '',
        middle_name: profile?.middle_name || '',
        last_name: profile?.last_name || '',
        sex: profile?.sex || '',
        birthdate: profile?.birthdate || '',
        mobile_number: profile?.mobile_number || '',
        address_line: profile?.address_line || '',
        city: profile?.city || '',
        province: profile?.province || '',
        emergency_contact_name: profile?.emergency_contact_name || '',
        emergency_contact_number: profile?.emergency_contact_number || '',
    });

    const submit = (e: React.FormEvent) => {
        e.preventDefault();
        post('/patient/profile');
    };

    return (
        <div className="p-6 max-w-4xl mx-auto">
            <h1 className="text-2xl font-bold mb-6">Patient Profile</h1>

            <form onSubmit={submit} className="grid grid-cols-1 md:grid-cols-2 gap-4">

                <input className="border p-2 rounded" placeholder="First Name"
                    value={data.first_name}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('first_name', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Middle Name"
                    value={data.middle_name}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('middle_name', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Last Name"
                    value={data.last_name}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('last_name', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Sex"
                    value={data.sex}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('sex', e.target.value)
                    } />

                <input className="border p-2 rounded" type="date"
                    value={data.birthdate}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('birthdate', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Mobile Number"
                    value={data.mobile_number}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('mobile_number', e.target.value)
                    } />

                <input className="border p-2 rounded md:col-span-2" placeholder="Address"
                    value={data.address_line}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('address_line', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="City"
                    value={data.city}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('city', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Province"
                    value={data.province}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('province', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Emergency Contact Name"
                    value={data.emergency_contact_name}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('emergency_contact_name', e.target.value)
                    } />

                <input className="border p-2 rounded" placeholder="Emergency Contact Number"
                    value={data.emergency_contact_number}
                    onChange={(e: React.ChangeEvent<HTMLInputElement>) =>
                        setData('emergency_contact_number', e.target.value)
                    } />

                <div className="md:col-span-2">
                    <button className="bg-blue-600 text-white px-4 py-2 rounded">
                        Save
                    </button>
                </div>
            </form>
        </div>
    );
}
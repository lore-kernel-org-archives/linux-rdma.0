Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363201;
	b=Fa6eHXyzIuRE/TgccTvAB8B2fhfLgUIEeHkVcXYpiSUR5eStSbn6hq5OFesoL09JS1Qc
	 KVV+2AbRFR2Csg9zib+05k6PNcYAShKxSoaJv87xLS6RCvPXiG5i5UnuV3XO4FQtg8B1H
	 wRsAFTb0y6yad4bAOhEXW1zSRMOxr2uKPdRivOdcp6/E+1FDuGPBX/sDJGSHjWhZQQ4lm
	 H31/FXqKIVI6Hwqps7eUvz3RhH3qxUycAHty1tbTcMf3886/mLMaHXjDB5j19UL+r4Q0K
	 zpg8CVbNEZmAqR9wy4urkO2bG/zxPS8rmIZjauJf4sZ08OHU+iJ8jzgqN/Ch91iO5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=vLfdo88dDE+8KXfCzQTiyUfIDHBhSfMsDeCW3rv3nKA=;
	b=Omr53NJdhaKsJK2cjzESyK9Wd0KYy4RP1clZ4CvHJbEJrWBu6PyLshUXOZNzPTSEd+RI
	 D6wwdwqtB2fkQ82gAio3CdioRu+FNCOtptivMKVNt7LBy3gMEIzJ4Tuh2M+4h5QQBKzo8
	 EpDaC+GxK1YjACq9Bblq0nDFxjaBfXetGuV8FrtvJ2zC/lGl7z1JBHyg5mtOtrazBMy0P
	 /HR9RnkO+tTpOKhLrpSiqUEmARdDWbStpw4me4RADR7CZrdoW4PYKMwN3XRnK3ZIeO/af
	 xNXWmpTL9Nwf4hxPwgXx0FCF+cwDINS2x9uZ5EFJry5WAYyjg+R7h8AFBWLqh5K6MOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jcdn4cwu;
	arc=none smtp.remote-ip=209.85.160.225
Received: from mail-qt1-f225.google.com (mail-qt1-f225.google.com [209.85.160.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EA6606A32E
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jcdn4cwu
Received: by mail-qt1-f225.google.com with SMTP id d75a77b69052e-56036ab118dso8650631cf.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:33:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363199; x=1797967999;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLfdo88dDE+8KXfCzQTiyUfIDHBhSfMsDeCW3rv3nKA=;
        b=RkEg12bAb54HfGbUX3K0hw6vV1D78y+60FI9UpDBRzDgcIhRuj2+PVAE0oNVzlv0My
         e/cEHGs6Gn8bx3geCTUK4T6AgRK7zc7Y9KhEMwyNe796vjHuvFD2WZ6aqDzuFlfqnsie
         O0PHIyT2qeWp5XBrLh//fUhd0i+StmkeL9zgtqqdUV4AwIe5J/efR+c5cqXZIh6H8o5l
         0baQeIKXu6SQGnFa9XjYa0Q9ZFNos4ZQqlKdeW4Fa+h4fENlz31bjXrYjSARkMLUXsF5
         cRgJNmYUogsFHj+IjnozeJg4QW5uY/wcydQKuv5Wzd7nqcPwUQsnAEd7TyfXTmOHZKH6
         h/+g==
X-Forwarded-Encrypted: i=1; AL+hErGN1U6M96nXe/YaTMQ/FZeomukWlPOU8wtOT/7ay2/kho0lrSz2XHYemOHjMNECRhIMWIk4JXlajC6W@vger.kernel.org
X-Gm-Message-State: AB4q+uHET42CxiuUn2KhNErb9GWSs/AkaeHhMJ7LjWkNCeFXZoHfTOi9
	6OilSvL6fWqy7GtYiJqIpI9tVlOuJp2V4xWLgl+xwlOIy1N8T1gz78H7Y6jACekay+sJUBsG4Id
	DfFyjG2+f4JT4YEJaiJDw5bAuZwFw7ecf9W1D3uls3v/N+/d9YnFXKTbmMdBwRf74udFgPkGFqg
	8yT7VnAqKmC0V2JjURizDBORV96aE4qx8HnT1rdfONIAHMulqMpcq6B2r7aWeWISlBAgDHHqmTa
	0gx73XLMBJzjQ==
X-Gm-Gg: AZFdTZdni861UqR9B/pmc9pNBdNkSS/XndMFBlJEwLjh2G3UojW4/QPjZp/sHwcwXMj
	O1lsrn7TJciqxwQIWx4je6MfivzT959z6in/Idzs8en+QaKnw7uSZkxg0jPdHTHjKEe2ZjjnWUa
	i2jvaXpTUGHgWkMZq9lpwoyjHN1K0lEX3TI2YT2TU9P7vPZi9+90GVghGN3DUkVDm9CxUmdt3va
	/PPsGIJm8VRKOIF/38lzGIYC0SQ6gogjxOHgBIpSxVSNUJxFzbxHQy25qt2J8n7lvY1IkZtJlOc
	jWBdvMWbH9ORtflpY0h8h6yVJ+G5f3GurTtzE8beJm0Nzc7lUct51cbenOR886jhj5OflQep6ai
	DEumWbDUBo7vg8cYmqSNBZvqz5rCvxDO6ttMx55kFPVldC92Q+ddgq+wZZ/mDKy6C9ZbU/6Gi9w
	aT/j5DDlPtk/IRRDFPAnccYP6svld6KA==
X-Received: by 2002:a05:622a:1647:b0:560:2965:172 with SMTP id d75a77b69052e-5603dc91459mr7536801cf.10.1797363199507;
        Tue, 15 Dec 2026 11:33:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5603e0816c8sm13691cf.55.2026.12.15.11.33.19
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:33:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso983325a12.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363198; x=1797967998; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLfdo88dDE+8KXfCzQTiyUfIDHBhSfMsDeCW3rv3nKA=;
        b=Jcdn4cwuJXrF6ERf8ClU+6dt/CIWvVK3VJRzc8Sj/chcz35tEejedb/4ZNDck8KYeU
         n/dmGrWRvUnWE859PDUnbijM140OmUWL+5BkSkMqYoNddPDScFdMCcIy6no5YFahnoAj
         dok1HkHgc1cknbto9Gwxju8fFLwI7+zWYqa8M=
X-Forwarded-Encrypted: i=1; AL+hErG0OP6QVqOc8Y5WXBbqIIgDl0dx0tfXrokNo/lhNI4UddwkUs0WOYOoLnBLN9q/7sXDjrSMGJUTLiSy@vger.kernel.org
X-Received: by 2002:a17:907:72cf:b0:c56:7041:d516 with SMTP id a640c23a62f3a-c567041d705mr31817866b.13.1797363197854;
        Tue, 15 Dec 2026 11:33:17 -0800 (PST)
X-Received: by 2002:a17:907:72cf:b0:c56:7041:d516 with SMTP id
 a640c23a62f3a-c567041d705mr31816266b.13.1797363197428; Tue, 15 Dec 2026
 11:33:17 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-uet-ib-core-v3-0-3e7e7ffed2e9@broadcom.com>
 <20261109-uet-ib-core-v3-3-3e7e7ffed2e9@broadcom.com> <20261116143818.GB34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116143818.GB34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:32:49 -0800
X-Gm-Features: Aa3M54opjybysn_W7xoYPxqQ_Yj8eJziEBX_7Qv9Q10SpupIG6z4gkyv6ZfowmM
Message-ID: <CAMouMYKXK=u+9LO4Maw3hbpNMSEBxnsTb7W=bNwZFEKnWZ+h6Q@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 03/13] RDMA/core: report the reliable
 unconnected device capabilities
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000f717830662b13af3"

--000000000000f717830662b13af3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:38=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> Does RU have to imply jobs? Leaving out the job ops works fine: the objec=
ts disappear and alloc_job
> returns EOPNOTSUPP. The only way userspace can tell is max_job_ids =3D=3D=
 0, though.
>
> Would a separate cap bit for jobs make sense, so IB_UVERBS_DEVICE_RU mean=
s just the QP type?

No, RU doesn't have to imply jobs. I'd rather not add another bit
though. "max_job_ids =3D=3D 0" already says the device has no jobs, the sam=
e
way "max_srq =3D=3D 0" says there are no SRQs. In v4 I'll fix the comment s=
o
IB_UVERBS_DEVICE_RU means just the QP type, and say that jobs are
reported by max_job_ids.

Thanks,
- eric

--000000000000f717830662b13af3
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVUQYJKoZIhvcNAQcCoIIVQjCCFT4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghK+MIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGhzCCBG+g
AwIBAgIMV+ot3F/3fQjMh7yLMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTIwOFoXDTI3MDYyMTEzNTIwOFowgdExCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEOMAwGA1UEBBMFRGF2aXMxDTALBgNVBCoTBEVyaWMxFjAUBgNVBAoTDUJST0FEQ09NIElO
Qy4xIDAeBgNVBAMMF2VyaWMuZGF2aXNAYnJvYWRjb20uY29tMSYwJAYJKoZIhvcNAQkBFhdlcmlj
LmRhdmlzQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBANfEH6AC
+LxMFQKtBM+3IIkk3y79FdNJ0aSEtx7ylIALY2Cy+w4cZ2mnTQBz8I/fcvc+7Nu4+C82MEouggu7
THSLCC9N61nO6/woOMp7U0lttATSMIeibGPNnU8AizWyI5DxXKkIG5jv1EosjdJwBsJ8ZntvpfIx
+KplEkYfqN7Sy+7LOzXXkl5KhTkDELRuftv+sahPNzVHW1cJgj0HjMb1sCrFjzcAuO27JA4geQXW
cl+gyZDv53xtHnMSNmIoqDEINo4yoSHYPGK+cTtGC4K9a6yCXdP2zyLkkSQtZ+hEUOru4dQ1gIZf
4bWVHOILQGaMbqVAVA1OrjpUNGktgz0CAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
ZXJpYy5kYXZpc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFIjgxJwMJZ5pkTAB1796PUvJ+W7DMA0GCSqG
SIb3DQEBCwUAA4ICAQCM/INVouXcD/gHdJNCPtF31BpLUwHGTj4BlO4083w8xuxt0iSjyb0EKv7S
LBz29Dw9scSTMRS/sY9dotjJ03vVvzceiGB4FbMIZNSKHTy1PTNu0oZR7TwhBEEZHC4RtST9S2hU
MvDagOAWRM/56PG6FH2i7dnhwtcnsBX8CMeVJQc6SB21LuxJVqgULli/kbrkr1DBVMh2f7oCFHVu
0VgtvRtACeQVi7ny8wspKNV/WXN2IqT06c0vtUmFUPkidlgGxMzYCfQXbXcE3YvA7+xYqmCY0zdQ
f/ira3VJoAytznhfRSBRV4gmlChdSg8yoaM6LHNE7igDDqhVFT2QCqkRkIcPOCQYxNE4kViiDKKo
3VFnREnYmLzRbJkdGY4X3m+N7HOU8R99Zeatx6hN02eJQH1vZ1J9cH4SqxuqDxKi05n3SGE7J4Wc
oNsgfaIDL28JX+2JBG+gKr/vvjocja5y9G43gvIOs9yEzGBt91FCuuwPedXIIREUcqJtq6+MOvAq
ZMEsct9jQXibihTD7z9wLTIkXqOHumCc6f53zhsQCRofr8m7Tm0YrckGCHd0BowU12A6oVax5xEQ
6j1hyszkhFPrlLKAlaFU7VuIwlcjKvN9XYrmOfXfTnYoVV6f1IDwhgbtJNlKnJksqoCzfsbAVd0e
usA704DOznTCfAYJqjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDFfq
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgqD+0+Eniv+aP2gb3
BLEN86jvG4UsSLwPz9PRjT3NdG8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTkzMzE4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAt91jP14jagdYotlPvQAHzV/OIur8vVEUCF9sltHB9VB32dVWkBwK
5s4Wzp2Thf5SDQC6ew7p6IymVUeE+9k54KSvKdKvqvuEPZGaUmlENH3TgYacEZHru+6yC3UgnAVA
rMM/pmE0l6nxdj5hMvgYtwof6mpenRS390b9A/sFGwUQoqQB727YPAbARB2Ry9B8AINMi3GZiBNM
IcDa6YiUTXzTYSW5D1kjMDoEW931dyNSYURhyhbPA5F+UxlCEtz8dJfLIwKGS5GURuvQBtGjs2a5
ApRbXtChhu1Zk2scmSHoWA44gzXhg6erZM0trywUrnPwnxreYKF/6P82y/Ljfg==
--000000000000f717830662b13af3--

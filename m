Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135761;
	b=yfRIJVLuKa/d6H8iiNFLPfvOgnssVqURDdxJqAQocE3cuqQnQf+bbf6HL9YM/LXn5EAQ
	 tz2jZD9Il1Vfa73rCHWH/LS1wOtpuC5MmoTPLZ5QVP5/zNj0W+n+i6eHU7KuQB7nsruqg
	 KCsiMuE5rB1ANeOCb3/TTPAmASqtqBLQS9AzIyOg+SqlrYNHBAZ9TxvFWOjtgeWETF8VU
	 mw/13sEV3IqKQGwe88GZRG0uHlWJJudXvawgw9/SqsS6U+mE+Nu//xKVsAeNl2O+B6PUk
	 IwRV0lvdIxZ5n6kkDxSPCtJ6NJWbMzWXzMOe8BgLIniFllUq6GYvY40PcX7SbuCVo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Okx3lvmI+K2kA0NlVLIzApYMrH4VtDPEglOR08gKZ0=;
	b=MoNQFrjRV+YNCD/XpNlf7yfTYJ466QZPEs1wP6smH3RDo4j1fyrrsNCiBmRA0DB54EA7
	 vPNSJ9Y0e8GsihZQvxCAMnmShG1TuwSAJJ2XWfcxcu8qBrXlLyqzVvdhfHM2VQxvE/9SA
	 EeoqWjKMDtYrSUnLNEPDg6cqYm+e90MogIK6oDTleXL3YBkY20mp7TTeYqgD+Jbfk6kXw
	 i2Et8+DpKhoh+Od1V3QTY6jKazsu9+pcdZBHsGemhHzVAPmlPQdP0wLSZHY+oJbVu4RFf
	 Hf7YonthIShnqXgC/PSur9Oos7D+50PBIsJXj4+JIdNzRScxhoeJ4htF//roFJ6uZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AKIAfXD0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F66606A321
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F66606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AKIAfXD0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so18265135e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 10:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798135759; x=1798740559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Okx3lvmI+K2kA0NlVLIzApYMrH4VtDPEglOR08gKZ0=;
        b=AKIAfXD0rf+K0ylplntCBr32D12909kZVKrUR6+CcWjGLpW7hzWVY1kVyRskaiav3W
         9ncWW3EOUF+FScc7qcyDX+0d8fanYPbx068tbXXtTS+tFN6/UeQIWa3h1iCcsV+qXIrx
         p4ae8guT2ZDaGnPJ+9hLaPNjzWoNjv8fA9+uMF1SO3mzBa3XAZkZ/eU3f3hPTt69PBLi
         +OUut8f8tExPaSTaBtJiy7UUbYA+ESsgZ/M+7IdVlaVQeVnDCrUU3Zr1QNx+TRxmueRp
         DU/0y2kfljoldNTmnqtxr0Ih2WQA1I0On8qLH2JNFsfLWsTsXLzOUKdmRs/cGA44sG2I
         hraw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135759; x=1798740559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Okx3lvmI+K2kA0NlVLIzApYMrH4VtDPEglOR08gKZ0=;
        b=R3k2AU1jeg9jo+lqfXPv15pcPxE4XZwIYTEKa42YTTZm28gnQbteo3vIl1lC4jt/st
         ZyOW8Ki7wkkkbmin/sGkClbftsYIPAa7+Pq8alqYTRoX2mgwGuVFSaU4rne0CtIRhlyb
         ypt6VEFXZ5Jy4o+LWb5E5xImT5R2Vz1LG7fOSBR9933AFvqjrIAQgjBwaS4k0yoKunam
         Zq63Wk+aKaDjr2V0mXtFrcE9e4o0j16cBLDiQfjCG3epBT9YE6cGEKPBkHHacxwdxGP4
         jw2PQAvAexH/T3dyaHRLeFNsPhCI3eHlXvOTe0KDhcbqKEkTrbTkYReiXZKvXyXDsfz7
         JBWQ==
X-Forwarded-Encrypted: i=1; AL+hErH0pWfFp05On2qrODp9Xu/uExDlbirj6r8H3elFpopFUau1YNd2bT5PVuKoCV22+P6UhN39QloIxElJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHPGLTMXedrOLkor15Lg+tFsxvYvSn8aWBX6d2NtwQqQcMlL17I
	4jUwINi8um9Cw0YxKQw+SIfoZALhMDuyc17iAutAHx3WRbe7ghC05Yj7j5SKUaP+SLI=
X-Gm-Gg: AZFdTZeecDtJLyy/pNTX3m4Spj/FnrunZ0KIREjYE9onodIP1yqtemhDSadLFxCQc+t
	lXkql4j8ei/n0ifhkOdEYZU+rCEY1ZFozSfcIG1AHx4qOWkF5NPI7IOBwc9XmOSK5V5ENIhv9yp
	MaDJMhz3SH1igU1pGxLm56DV3EmoXh2aD5efH0sQKQIA2DevnxIZArE6U+9qJ72L8qk5osCgsX/
	tk5kRwcEmNVb+RbRuKJuKhjoXykJ+1j6shvQN2MlSVgOJ+mIzRBXnM+JOIMLw1IM6BrREJDz25F
	MiITFduAWjoj3o0094fqLLEW8UGBYR3JDKfHLgX+OhommuxE9wskENu5KYKJaHcYSrEZ0Ylb9mN
	XZq0purE7JItAcjUhG+guSvEIKXVfjpa9A31PpuxI5JqNa+Xz2vyPXiVBC3ImY/q9yN7Z6OmoeW
	r8XafOjGJl2Q8t7CISQEhCvUfiW766qqnyNEgBFzHeMh7BNHJGlvZSRgO0JqicTAg99RHcxTAD+
	UfPl4erotMNgzssRoqExS9Iz9vBYNT7e8aHOA8PP6E74NIVSKwCvO2fq7xtCDudFk96MKaPTXTG
	xj02OxRCyiWmR21klarlVUjbkiKnoRymNYXjByEKeN6Z4CMa5SQz261tGKVK4NJh00Y6bZwOIlx
	+h+x4
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdcf8cc1a8mr169385395e9.16.1798135758684;
        Thu, 24 Dec 2026 10:09:18 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm30468925f8f.37.2026.12.24.10.09.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:09:17 -0800 (PST)
Message-ID: <77c57133-9e29-4d8f-93a7-a115fd3fd2fe@tasoulas.net>
Date: Thu, 24 Dec 2026 20:09:15 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] RDMA/rxe: Fix send-queue completion error statuses
To: Zhu Yanjun <yanjun.zhu@linux.dev>, linux-rdma@vger.kernel.org
Cc: zyjzyj2000@gmail.com, jgg@ziepe.ca, leon@kernel.org, vangelis@meta.com,
 wguay@meta.com, dagmoxnes@meta.com
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <89dc2453-9542-4341-b89e-434ace1acca9@linux.dev>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <89dc2453-9542-4341-b89e-434ace1acca9@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Thanks for the review, Zhu,

I have sent v2 (change-id 
20261224-b4-rxe-send-queue-errors-cf87bdd8be7f, 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net/), 
addressing the sashiko-bot comments on the patches. The "Changes in v2" 
section in the new cover letter summarizes each change.

Best,
Vangelis

On 12/20/26 01:46, Zhu Yanjun wrote:
> 在 2026/12/19 11:00, Vangelis Tasoulas 写道:
>> This series fixes three send-queue completion behaviors in rdma_rxe to
>> match the IBTA spec 11.6.2 and Table 83.
>>
>> The flush fix is a prerequisite for the two status fixes: the send-queue
>> flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
>> WQE the error occurred in, overwriting the status rxe_requester() had
>> assigned it. It now keeps that WQE's own status and flushes only the WQEs
>> behind it.
> 
> I checked IBTA spec 11.6.2 and Table 83, and I agree with the goal of 
> this series to return the proper completion error statuses. The overall 
> direction looks good to me.
> 
> Please address the issues reported by Sashiko in the next version.
> 
> Thanks,
> Yanjun.Zhu
> 
>>
>> With that in place: return -EFAULT for an invalid MR lookup in
>> copy_data(), so the request path completes the work request with a
>> Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
>> Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
>> data segments sum past the port's maximum message size with a
>> Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
>> did not detect.
>>
>> Vangelis Tasoulas (3):
>>    RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>>    RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>>    RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
>>
>>   drivers/infiniband/sw/rxe/rxe_comp.c | 25 ++++++++++++++++++++-----
>>   drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
>>   drivers/infiniband/sw/rxe/rxe_req.c  | 12 ++++++++++++
>>   3 files changed, 39 insertions(+), 7 deletions(-)
>>
> 


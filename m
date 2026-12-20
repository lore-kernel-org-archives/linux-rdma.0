Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768961;
	b=pvNuEpb8J82iPOVUcsNKGALqMlRffYbajKWVZ1ZXfkmLVkCb2gRzilhpdcsUPG6+qqUB
	 /kaESbLskT5xqiZUy5iRCr3y5iKSPn3A9nH51bvy5hZ3S0g2s/W0UcQxbextQfFANuPCD
	 bx9cCUMvuF4FVdVoejwskNnecy6zyibjtTki2RQ5Hb6R5ni2zirwFv1kEtv4YjVCb8mMv
	 0UfH+uE35eEZK4m0szYHKpoYWDIHT1jT6UlPHI51nARSKJWfjxOeMEGSP4/vOaciWwDcA
	 5laW3RHHh72mjp1DaljZOe2p+RLslOV/z/lOXt4/bINB1sfKHUTTmJMbk949pKju+xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768961;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ok50WekPalQnQDTSqCdWAm7tOj02AG5nsKe3Znw9dMQ=;
	b=v34iVJ1pEvdx75fdS08+88vm/CdrUURBJEacBv1O9DMi8jBZAJ4lWNm+7dDudkoSI5RS
	 UpCcpR9mfoLcAWzZLOhPnl/bNRjYAEUYoy0LQzpAafM4dgued3rax9DdNU7DcdqcNNpxo
	 gxPj8yXi9V0m55S6tdDybmYWnIu4+Fft/FT8CSDINEIHZSJSC3DPWfFlINzrzIDwnVYwo
	 oliAD/98GxdwyyfdaBSz8dL+3xp9lqm36C52IzVPvA3lreDm97KWYWbR3Xz1KnCgtY02a
	 K+cSPcovl1QAz7pqJS8sn0fYGA6HaeTN1K+X0ydG3ivVpzks7SMycpiwizDAc4wtxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=FYquV3uE;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398C0606A31A;
	Sun, 20 Dec 2026 12:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=FYquV3uE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1797768936;
	bh=ok50WekPalQnQDTSqCdWAm7tOj02AG5nsKe3Znw9dMQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=FYquV3uE1F19fjaZe9FPmnfjBWr/8P5HCk413sUBVubS7RzK2m/D2qd4HrdBphyb0
	 JZWEFPiXeOq1KBB9zW/SC8s+d/9u8UMqJ5KxWOkQVONd+APMoMQgqOb1kCw+EjyXFw
	 g9N5KZwku1sOLluPptkvCBTs2UkHm4RKqlJDioP8=
X-QQ-mid: zesmtpgz4t1797768932t26869738
X-QQ-Originating-IP: 48pgab9cOGIR9KQYivlZ/Q8aKEkC/3Vva2mG5JRHYPg=
Received: from [127.0.0.1] ( [153.3.21.169])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 20 Dec 2026 20:15:23 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16688987693100851150
Message-ID: <E78E70BA43F63FC6+d4a06868-5508-4b8d-835a-ecd8f14c189f@smail.nju.edu.cn>
Date: Sun, 20 Dec 2026 20:15:21 +0800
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
Subject: Re: [PATCH rdma-rc] RDMA/iwcm: Prevent re-entry in iw_cm_accept and
 iw_cm_reject
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <15D94B22E270AD79+20261216184238.867556-1-peiyang_he@smail.nju.edu.cn>
 <20261220100352.GC21659@unreal>
Content-Language: en-US
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
Autocrypt: addr=peiyang_he@smail.nju.edu.cn; keydata=
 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
 Jf2f8FkzVjySi3JGfg==
In-Reply-To: <20261220100352.GC21659@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: Mq+dXfLz1bhaTwAUKnbwBtcvnM2Uft9JkUxKw+RTnecNhBezcg3LSd1t
	rHpKBzggSyYGTyv32wZXCfSU/jAMptFjGHJ5CJ3r0QTxPyLQJ+WUVKd+cgSEJx/wm/+tSu2
	DakNevI+lB6+dR5o5DMFRh0c7wHabi7+SZqnNFh4r0F+CUrFUg/arWApnnt2zoMfRANMSCh
	cXhVwOB+TWKB61BDzimySqH8mD//hQd7KkXvV3+aX/mGmIh4In3ouXwcOXllgXVXvzjsGuQ
	qKnRKber0XzwWDyPgQfHys0iEC75lTvfGOfdSl0HWsMTZWvLCLzSHIRhvyi1ui+CbkI1ehx
	p3t7HSd8jXHUC+lY+PDSu5hnn/eJ41b5hmprN4Jtdzj/4+Dp2HZ8Dbt1YpSexkIF1T1dM7g
	a5bTc8QyN4V3zb1KrhHSg/bg/1Xy3dbBqOysxnGTpss+P4FhUoVDCoKPOwg083ogNpYbKES
	n9S2CQfOToSpZFjM1IcIHAJSTj9SwiJGd7BkHo5N3q0n/CqtC5q537Zf9LiGrjVRaH7Xis2
	hgaXbPtxk4fYM0AZvdRd4gEWOx60agFJKSLmVwrfY+mFYL6XkbUo76U1PuxIiizBnzV1E5f
	HPTVuqBjUP4kKgzhLvpYTzOQ92bBmjQfu7d/kmiO72MYQ2xIVLzrZMzVwsHoHXhvvaitm0a
	t7+N/j+ZVylHvdhcMePlbSZMohYqpEzFWpGgTmeNiUmLFMqG1smyaBy6mqyiMV3qBdUBfG8
	h07DP1lqHlByWdmaFkC7+N8P/Q8MoQN4u3VbeIhCMXNct4jiuj/tyEHVNttXWIyGIegBiuq
	7f0qki19r2XIZMYABq1G7lwkeOaUHUAnZEJIJEDAp/DgWA3JSQD/0micAiYwPBIL0irDEi5
	3ceR/Lxbj/EBPLDZTo/pdcikqdz+Z7Ffepmeb651kZteFBLI92sEgKolpumPsFvhRs+0X07
	04eWlaf8OWh5/cKMqDRa+PtokZDCRRR47yieHq40kb/PKYic3chBBkKTIC2eO+WatKqGdwF
	bfNc4COj6eEwsYD7Zb
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

On 2026/12/20 18:03, Leon Romanovsky wrote:
>>  	spin_lock_irqsave(&cm_id_priv->lock, flags);
> 
> Move these test_and_set_bit() calls under this lock to ensure concurrent
> accesses see a consistent state.
> 
>>  	if (cm_id_priv->state != IW_CM_STATE_CONN_RECV) {
>> @@ -646,7 +647,8 @@ int iw_cm_accept(struct iw_cm_id *cm_id,
>>  	int ret;
>>  
>>  	cm_id_priv = container_of(cm_id, struct iwcm_id_private, id);
>> -	set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
>> +	if (test_and_set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags))
>> +		return -EINVAL;
>>  
>>  	spin_lock_irqsave(&cm_id_priv->lock, flags);
> 
> Same.
> 

Thanks for your review! V2 tested and sent.

Regards,
Peiyang He



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199375;
	b=aZb68ZILdjCnhz+XLdjc5ikfy//DRcJqc6bVDo9dlCvuIv6JlajuhHQIL2mjpXVbM8QM
	 c0FDwU+CZlDN16/KsJYg+lbsnUxbme28zbb69KwEc1gDxpzTi6TL36jF4tgD7EPQn6oyn
	 DAbgpGLnSWUmZQmKxfO9FyCLqItffbxeUA484u/cFiYqp/GpLmizklH6FVwSjn3z218hC
	 gOH5cpR/u0kjp0wrPtn9toHtA6fadzjbTfU2w2tn0Unobbx1QMYGN7LJ668rlUZWtQocv
	 7mTV/m1pmdpKLTaa6IOqzWRH7SHo3eea6tKtuR/QNgX1lYHB2uJNf5kcJF5gkbOt63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
	b=NL+MmCjwswymEAbbJKXDv31o9SaelQinwZVVzvbJulouETAkZD/QHJkHOVZX9dbdGCZa
	 ZTsK0xa4eFg25nWUEXJnaxC4zdBGrNdKvJKgx/+gIP32l0h7BtIMe+GrZNSZ+SywxY/0z
	 xxajcNavDf7r3fMXApMBwVOczEyj6ZHeNCma/SPV0rOc5W7c+Ed9rypTcAquBSvPyJbi7
	 uwc02dLDRtI2UMYW3Bx+9EuOe6EwtajVApnjzdQj7neYVTQ0oXBqDxU7pzhHpCsaYSreO
	 0ChhmrXHFsC+KpAY8rfp0O4rkkdBF00125pcm7DFIvp9s0FUX0pUwd6BN2k/Ikcj5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65D0606A32F
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 08:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so6273779c88.0
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 00:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199374; x=1796804174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=otgv2ktabUWR/xnF5U6vJjDK/OkCNEwzWTXh0x4g9wcG2wgms+fRk0hMaMBzezP6Uk
         F4w+t0xqWohVonhKjJzXLCt3GKD7Ws75yKfxAVAwYou6BWus3dSiXtRwj+BN6SnEQ6wt
         jkD9sYn9HdHIBoEBvl/fgvyEiGbW4nhpeLjKuevzck9ZmsAHMHPkMZIuNIp0P99bIfjn
         Ws3ePgW0JuVoCMxIghlqoiITz6ny+ow+TyvAlPVHRuLH0356J23FdFtYrYdp9odDKSL8
         b//TwPtJaDS95TNM5fNp1iuEZ/KtxY573/sVw6h/NwOyO6khzFr3uHhbPtUU2QspGfVe
         SV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199374; x=1796804174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=fIWkuShbsWV+68qm3PELSmm2AqjJoYsB1AtCWc4LYJSJ3/fLc0fWwjYf4A8HPvlBg3
         uGUlEvOoTXgZdlUKp+B5ES7rYn3YVM3gAYerKSpFibVf0Tqszs/5uIyphvXOeHfu7qos
         yPybU7gTke9Y34e9xdGdzkPfa8yQQN860ANY9OISQ/qbat/mZDn0zdG4LMpGGWvWvHPc
         Bh9Gy4eLxkjEkSeosI/8n+VOu23eEGAwZfyD17yaOjvJKJteJQL8pYKtvmFoccDwj0xD
         vMBZcdZezEBvEqyI0UCeGLFxNYUbwS99vtVDhu4OH/H20DG9yHXWKtYsRhiDff9CWwmb
         8PEg==
X-Forwarded-Encrypted: i=1; AL+hErGKdcfw3wl2844YAx3XHkIfFifxuWQ8ptMVmfu2UOjHo7DKnvJz6NMzwvgkfNmDONX5pzekVrwnlcej@vger.kernel.org
X-Gm-Message-State: APuU4Z/6anoo6aDZmbs7ZwsVn4mqcsjeAJSQZnEi8skuopIl3PpY5lSe
	JJfSp9NC8KnGC6NHoxeZwM+hxZivGl+Lp8crKnejxyThr/l2EwvREE25
X-Gm-Gg: AZFdTZdRryl0jf87ogAQIyZMygscCQ7ug4vYRoIgYrS6y+5AZui6QOZ9YTzoc03fOEB
	Ch1nNUCaHnBf6W3DdaT1B2BnVNsl3fhrzhfYWbJfByTGEwps18qiTGPoilCo154FmNFoQMxdm43
	ySjnA1PZisUQyuLnzMZuOUsvrwrDsV8Y32KeaxDnc71qblW3jvDcNkZ03NfIK+/OI4X0GLiCAvp
	7jW/32iZSwVh+9NmQkU/FK1venKBIgOKZ2v/3BsbrtReXsqiLPloPuE7Xn3X/L2p4gx1LolvCY0
	CcynToem5u2ScwrFlISZ2aQ4BD4Zx1g1T4tjdY5lEjPI21cjL1LoUhNrD4v1SkAOIviUXkcTE5v
	myxApx344VV900Da8ZOXzcP0OemFldsf5USA89wDcWQJXEDqKTodNa6iLUqlTpvFuysyrDjV//y
	BDO1rzvs9zULKJRSkJqwq3re/LYIYLOMK6NR9zQjcoQH8IGdpn6kLn3NGZEVTiUBRF99rAl9UAP
	BvOgXBQ7VZLvgJYdWoz+Z2o5uzC8EBsPgvFkOBr8keqxvh1tE1Se6kY9YMeZwUGQFAglk7tuos9
	nFz3PU9D657aQ3btOOCPkPbPmF8E0+hpW+mLxYwPEx3UpvvAFnux5R/eYDK6tzWsKrkIOCAeOHo
	Ol4kaHBoQIGJUuozWSlKfoYU56nmnq8hjxUJ0fQcVAccHlAYbQA==
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr27367729c88.15.1796199373515;
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2600:1702:7bd1:29f:8000::1? ([2600:1702:7bd1:29f:8000::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm123760430eec.14.2026.12.02.00.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Date: Wed, 2 Dec 2026 00:16:11 -0800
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
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Language: en-US
To: Chuck Lever <cel@kernel.org>, lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, leon@kernel.org,
 metze@samba.org, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
From: Ammar Ratnani <ammrat13@gmail.com>
In-Reply-To: <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
> ESTABLISHED? The description of ba88a28b47a7 covers only the
> connected case.

I can say what was going through my head when I wrote the code in Commit
ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
assumed that anyone calling rdma_disconnect() on a connected RDMA ID
would be prepared for the disconnect to actually happen, and thus would
be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
checking that the current state is RDMA_CM_CONNECT would be a sufficient
guard. I did not consider IDs that never reported ESTABLISHED, to answer
your question, Chuck.

I'd also like to point out that the reason ba88a28b47a7 exists is
because smbdirect_socket_destroy_sync() waited for the event, and would
hang if it never came. I see that the wait was removed in Commit
4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
then the event could get dropped?

--
Thank you,
- Ammar Ratnani

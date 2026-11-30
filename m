Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059698;
	b=aT8k13KCwism6t9/Qs7sicImr1xFkjDjkAqCqWX31damfdardOxhUkFxsGCfh9x64+60
	 abMnHztd+SnDX+hGviFNGFAsGIXDgJeorqLgqxe5o2wZ/NBhGvgHB6pEue1UVw9l2V2Wd
	 QtD9Qema8/XwDAGckJohG5G3pg42KukbFMSf/cEO/xxoiwQRLMqNIJhszrclFw+9vFVz3
	 A2NGPkhYhhwxgBiRASGZaJWhr1yqstJzGHcKrL3HkE49Hs9bYEqbgoEoXjQyiXK1r9DI6
	 M1VKYMfElXhLcfv3J1vJ+1jxQqvXeBKR8nxBSffoHkxPgJ8ApllIqbOKdJW2YJkSIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059698;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=fnXslr8+bkE1Q9BrQb5PAcUW8TA9LFJH6cLW4ZL37oCneX5VBz0RfReorhy1zQrTXl32
	 s3EQfAsXBb9pifYJMn5c5CFPD4xDPwuy0mI7XVjvRWfgTHne+BPK1nFHgV6s2QR/mdA4+
	 MunoCWqe5vCoOz42PbfnVHg2C78+suTSki6JXqGlBErpNI7Hz39dRz7BtiQrkK31N9pSr
	 IkS3zlYzfQ0+mPEe5aOXiQcZO1poOMExqJMHJGfskMSP9F9Y5UHTJo0fPh1SLi7cZ4n+r
	 T8hnZ/UOH8OGNSnufe5EbErpc1ZndjRo415G6qTy6GVNJ6wy5tdarSXpT5wgOvnrNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95029606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95029606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=NjOGgWsy3FDLgVpxnu4mwB64yqXpQQi5GXZb8G66/KCndvPYC40W+FFcthcNZU9tF7J6rd
	EDoFJCXjxm/3b1FsXL+wSQ+GLq/CQpk3Gk8/B6F8uGI+Fw2IOj3DdhV6bbMb927mOMKClg
	gnivjPk2goT3FrseKfgSu+0HxvnBj5k=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-xSezq10YMNyBhlGDp6xuoQ-1; Mon, 30 Nov 2026 17:28:14 +0000
X-MC-Unique: xSezq10YMNyBhlGDp6xuoQ-1
X-Mimecast-MFC-AGG-ID: xSezq10YMNyBhlGDp6xuoQ_1796059693
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so93722795e9.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059693; x=1796664493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=mtdotyf3Kyf/y3U3M+dBrSXozoMsyT2CjdS4iWz/jNMHTULvG096IvfxFjipYMckn2
         9gtUtDd1JlTRVkIyegampkTc5mHYIofk9vYigA/ikkkdJEbzGBmgvPiiaqPcJ4yD/aTO
         1zvTXoJjrcYRA08Xtggtx1nGn0MGxs8Nox1LKPuSnhzIKSQsQzbPFUl019nVoNhoXPt3
         SfJjD9H4MXoVTp1Zgwcw8tOe7hfXQHLB8/9KDB7vFT79kovZ20WnkUm2fXYUPjyUbEHK
         bCyqy634KMrxYrm4a0dSPp0p7redsFysSUPJHBCWHBhOsupyai22g6qbIHwyr/qUo/PL
         VSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059693; x=1796664493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=vk/0pgLdx5l9yhc94LngLLQJ9hbPLsW+hp5oKLe8oG5f8XSa1RT9lg0RTMHkkcA8i/
         1SmGPB0xi+oU+IPSM4J7QF/oM2ddzUsrrBQd+HurwHh6z0//CV3ykTtTpaftdtEFjvaM
         vXdnY4A9760aSEIOsN+URX4A+9nu4PISR80wDsZuEF71JIDaqtXUXyjaosx0fkrIoOTG
         FYpBW6syNCYsHXXMMTzH2Gpr6h0eLInUyNLtdxrd1WiJBJUKztVEzP1u0iipfKsIWRBK
         90wQ6CO1OugGyWFqs8dqW16V+Zc5fRUqkRMPH2QS8Wf/H2tOW57OunydePQSnC1MYITT
         5UBQ==
X-Forwarded-Encrypted: i=1; AL+hErH+luOPhbZeRkLVkpM1gYL1XErN88PzG6DXa0h5KmKsjUJj19wIhS71KjSYKQ+7IqyODxvzmF05XKkz@vger.kernel.org
X-Gm-Message-State: APuU4Z/gA4B5+0CJaDs0hPOmliPV236B9kEyISYh05BvdDU78O4QPe5A
	Wqj2aW9Mfhs3iEFf/7vnG0iR6MnG2VlwEzhBSxCWBRwbeGvSeWmiITYBmRKirip/ojspd4LpxIo
	haYxwoiPWsm8jF+WTvWaJc2aHM9+g0egVFxoCr7BsXYT0IgeCnv4sysfmnAHLYIc=
X-Gm-Gg: AZFdTZe3w+FOy8fLAEOFCfVP6cpcn8f5RPS9k9Yv0/0u6tbKfyzQK+JF64GLrbnIhJp
	aZbFs3WB3YiPn9OQYfnWO+z13iJAdkuH+VMKT/VACkijduAVFOiGRIpUT7VEFiMvsHxTWc28KNS
	Q+AKiWWNbDq0T5ckt4bAILrdZVQwuJdr1IvN9BUDg+MT3rrPHRM1uRKavxvnv7AvD65KBgr9mWq
	w/DHop+J+DBsR7wiy7PCLFXS97inBS9fGGZqSBdfIWrSXDYN2dyolnQv2TmCskWbyRN17QPDPPK
	W5LHiwISFDKEUJocXX7s1ud6oUeycLBsdZBhlwGvM84MHv7OLMXssEb21dKZ1gdowIiHhTBoRRP
	xROShiXb3BdBoyVeVPTbmvHY2CuDSWMDDZK5CtBKlDcscQjSmDdXNP6/OeSn1FcV3BlGoL5OuI2
	aXnxofbbWYgV0KKY/9aoVvAOcEYvOdkXyHPkko0fB22Haa
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720575525e9.29.1796059693462;
        Mon, 30 Nov 2026 09:28:13 -0800 (PST)
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720574685e9.29.1796059692963;
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm66447421f8f.41.2026.11.30.09.28.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Message-ID: <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Date: Mon, 30 Nov 2026 18:28:11 +0100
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
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
To: netdev-bot+sinfo@kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
 <179550622759.3294.11500155506194750683@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179550622759.3294.11500155506194750683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:43, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
You need to answer here: this patch could be net-next material depending
on your answer. Lacking that we will opt for the most conservative
assumption (net-next).

/P

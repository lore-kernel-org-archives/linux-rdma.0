Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008830;
	b=CfmJJ1xBByawJT5GbieVO/ci9MM85m+rUY/RJYAYfodts1h+LBdXexHAH12WlK1LKB7B
	 SDsGuOmK1syGRZZwr/GoGtdp7lpFUQ7sOpAvmG4q2xiGcl/QQoTinHZkSbOtuCuYiEVNK
	 JKUDSSMgEklM1j5C8A9DJr38gez/KEYMkCAUqTu3WpOsdj5Gva+khfsjwo2QAkiFGhN/p
	 C2zfl0/O6w2yjuVYrQZimZRL5i+1KPehuyK5GCul8wa9C+L6TUDEsTwVBPB4ZxV4F3pxc
	 F97S54tv9ufxCES0yNqG+1lS9sPCorMepOBSR9rBitKRJaP+1A1dTHerPE1eZvy8biQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008830;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=sXp3q8EKi1RaxwgT1Y/WENN1bHoTvOFgsUi/qskn2GVO54a//S0ekQoLEPBC8An7ukDF
	 lV8HKHk+0qBSirB0ks+vyMSF1LLnsw5BpGH4WasHR9ijc2vjpq4qpdDFOK8dbmz5luPXB
	 TrnDjNAre3w4V35JHklbKKsYujIaZ9KlPDOpmxO1JyACer2A+VGHGi9+YqSvfN8g5okpC
	 43gtrz0CcqZEUitw7icQvd0/X1M34rssXkTJ0GBJO2o+gR/YwgIGFOqJhSzkcubkZF0tW
	 m29MPNRl33DWT25XzW3HYHqdbEGLU+ooRaZsMezdIZbELHmzG6iHpWLcP4f3YdFRClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HV+EQbnc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACE1606A33E
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 17:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACE1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HV+EQbnc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797008829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=HV+EQbncyjLfwHfFSpAsbuajW0H/8mnV0tjIBfn70Tqmsw8ogXCml7dnkuZrSPWf12jX66
	VbMmjLl6W5/5X5VGm4g1jcmx0vwe5vYItM5HpUXK0KKlaPXF5RIwZRQUFmCTJvoa81gN27
	L0unJuq2nxg8mlT6tHkhB5XpakEn8pM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-307-tnjMM2emMqKWQix0oV9_Tg-1; Fri, 11 Dec 2026 17:07:07 +0000
X-MC-Unique: tnjMM2emMqKWQix0oV9_Tg-1
X-Mimecast-MFC-AGG-ID: tnjMM2emMqKWQix0oV9_Tg_1797008826
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49d70f45b22so713677f8f.2
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797008826; x=1797613626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=JW7ZfiDN/I73J+qRKaSiYFqsJUSiBlJxT14HLF9u4WZPNkUtertqyFkJpPtHrUEV9r
         zDOy0uTKZ+F7gaofaT5BpeoTANsE8Rd6zs50Fa0qWzIW3Kcp5rGUIpXmXpxa/om3OHcU
         dee6HCTL0OjYPI3GQxYyZ5QhwAMPOvWOHW5M+DFo+KswVuOxNMo4Ri10AhxKUrGhywte
         vKIpVeUCe3vfWjGXzBR5hc4T3RkN7yMHZBY9o6mpj0O9YAwB8ulW9456GdOZTsccIRgp
         XgwEFLhhyCGxZ81rohFWNOtzrXIarQoWC4aDki6ANqA4UvjAhMBvDLwB46nDWtbgzxFe
         WWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008826; x=1797613626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=uNy6eY3S/EMB1vKtWuQXRquel8fLNfzYqI3Bqfo6FLcfVDwxS/+ZHY/fxZCir035ty
         ZE5DKxQxhiHwQQILrc4a6VlA8eQCWMqgP+klkotPZ0gfBabDiVCs29rXbDJWyMGsJ0tW
         8+uIXdcDxtUHflmYrQcL42yWqQKc8GyA2zPkj5mpRfg1DvdiLloX1w3GeQTElM4rkF4n
         q1LgLJDU8v/vC2FfELeml8Bktp065jXUdVB95zQ0fM4hu6J3lZEBaFnK90tttudhrhgg
         5A40j+++9k5Mgn6g0EeuIgRtDTIfd/6+TX9niJTavDKa0zz7iXeGBiohQlLHT4lRr6uk
         aYTw==
X-Forwarded-Encrypted: i=1; AL+hErGEQmHu16UGvRsd6KqkjwPF0yDy1qeizpICnCC9sora8jlEXlO+dEJt6bEwPXNlY3OgCMtHpyzRq4H1@vger.kernel.org
X-Gm-Message-State: AB4q+uGTUqtIjbiCbphDcJKEP9qvMFO3cgbYaPplKUafr0q+2zfrFKPv
	YRYBEpd6s+M0Akkk41JH5G5RLp6Myog6kbFa8+YPMfZA2g0YwJwMXiCOm6Mw3ND17ikBOa7NpMO
	qmZaqKn43wMp3uFAnytEqhczxmsYb9PcxXYwxgtxpLAYU6WVYygYKJ6QgZpyPgLA=
X-Gm-Gg: AZFdTZd5FMsuIH0NWUpVQQlCrn/2x+GvHDOIr9NCyUfjJVAWjatl5YbR/iGrpnhSWcW
	nPvGqNfNRcWOOY5opvSSr0+tILvnmDKRb7o+gDQ2TPrlX9MrwSoz08ApcJGLu5w2psdH0Xh6vew
	7c7PYDJu0apwCb4rkak570Pg9ok0nYDgZy5oPX7ScN0mlNaYsRd+VSzF2wTmyClOJTKxyfNk9S6
	wLixg+RxISHxskfNFN68+SUAQpUNHP4VsSfIAO+0D3o5qKLRY178qs+U6N5V4mGcXTNpoJUztsQ
	S7D4S++bflfkRTznFAHZPMpzBL3Cx34s2R/SS6yOvVyEsINUWTdwEI1QGphe2M0vcc7bvy0Xq7m
	cbM76IIBqjxaukC/OA9dkVM2y7GKVqacXOD+McGM3bsvFcUgKZgTyOUgnytA2dGnhf5GEZqCAx9
	W5wlRwjcZr272OpNEJh0TNnXDYpVuBYwtVveOIqm/ebp0b
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580157f8f.46.1797008825985;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580094f8f.46.1797008825488;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm6521464f8f.57.2026.12.11.09.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Message-ID: <1f852390-76aa-4d09-a0a7-d76659198dde@redhat.com>
Date: Fri, 11 Dec 2026 18:07:03 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Antonio Quartulli <antonio@mandelbit.com>, Joe Damato <joe@dama.to>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
 <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
 <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:42, Antonio Quartulli wrote:
> On 11/12/2026 09:14, Paolo Abeni wrote:
>>> BTW: I just noticed this patch was originally submit over a month ago. I have
>>> no idea, but my guess is that it aged out of patchwork (?) and you may need to
>>> resend, but I really dunno.
>>>
>>> Before resending, you may wanna collect all the tags from this thread (esp
>>> Dragos') update the commit msg to add all the tags and cite the various
>>> performance numbers reported by people as evidence for getting this
>>> applied.
>>>
>>> IDK though maybe the netdev maintainers are just waiting on ack from some one
>>> or something? Not sure, but if it were me I'd probably resend.
>>
>> We are simply more far behind the PW backlog than ever due to various reasons.
>>
>> After a couple of weeks patches are archived by PW and fall-off our radar. If
>> this is still relevant, it need to be re-submitted.
> 
> The patch [1] is in Awaiting Upstream state since almost the beginning.
> 
> I am assuming Jakub set it as such, because he expects any of the sub-maintainers (Saed, Leon, Tariq or Mark?) to pick it up and send it through a PR?
> 
> If not, I can just respin.
IDK who changed that patch status initially. In any case it feel out
our radar due to the mentioned time limit.

I see it's acked by nvidia and still reachable in PW, so I applied it.

/P

/P

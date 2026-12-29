Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549423;
	b=tPGIzW3gz5uOGiDHYtKMQT95QFa8n9ad0Y2Smg/Ei2Cff1wFAcU1mtYPEhdx/jxo2ALb
	 ETXfOlwoHG8/Zzk+vAJden6vIfq+YyA8mtGIgBUMhtaABsLK+kwh6hW768AzgvWubBmq3
	 QCwGBRN3P+HUiEZhGL191MqUMfsto0E/ClQEFQ1/VCjET00zRzD8U4maJawefn91/dZ7S
	 zjVPnrMDUZ7NvYrY7/pbQhuFlW1+pRtLVRcTDalRpEzcZyXsRFtEjun9CJedK+zvXcfPO
	 wBLcfVcSLgDtxUalwcfBSPREmIfu6eyLTqPqRzkXJ71IJEbjytlpvMgCUEVNMT1X8RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JuSLNjffL2GHpri7QxIr2pGXJUrq8hWABadHnEJBSso=;
	b=ae/ePkPBDCfE4vKsvwA/XwNKb2J6W7GIUaMFcJHvpxA8Q/qNwAJazriFClJ696SJtYcn
	 LQef0LMuZBtn1aBTT7n3cEBCFgS5gpAbaHek74H8Zq6iYw7+Tysf1fOgMsmVOjZnrRfvj
	 5BDr+/zq+UnL/wbEIBgbPZLYtCHk4SnvV4ApLavfKZabtYrRtLqje0pxs42kH2g/iLRun
	 Pe2sPxIHVO4c6O3JuMqpJAzGuwMUsYsWv6ODp/mPKaUwYHyctECVfh8Y70b4YajZ+2Qtw
	 Dp5RxkiycD85JVxv9ZbYqUsILwi1jS4JH29otNRx/WCb3ynnXp+97APIqN9qRJiiO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGFJwnRP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE78606A68A
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 13:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE78606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGFJwnRP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so55335335e9.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 05:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549421; x=1799154221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JuSLNjffL2GHpri7QxIr2pGXJUrq8hWABadHnEJBSso=;
        b=DGFJwnRPFVsWVuRykcJBS87y8ajL1Ar2hPZ4KvKZHmeFD4ckldSayg257lpiJVJHIB
         0OE2F6/rl5wXJiXirGfjRJxluy3fcqhBv1d1aDnS6uq7S+MUwusKL1GZpLufvnPPHw3d
         IBaaKmGk01wMICkTBboupOg+VDHuLxpmx7WMrphX/AOiDc3JPS7t7tsShNPQiq2rzj4z
         3fW55F7r72wggzrVPYfGSfGM9wWS9UW9ewJTz1obsQ3gP8/USSVoUiHYbLEMNm0B/PRO
         1/3IqBUa8JzHmBJaudhPHSKroM4c1RwfJyxhhrBGXZw3mEOFOpZWff/9frz1K5OVp4sV
         674A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549421; x=1799154221;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuSLNjffL2GHpri7QxIr2pGXJUrq8hWABadHnEJBSso=;
        b=I94RdGQZ08flNcDX3nMZ+uqSRDqQF7xFRCy4+fCakWhwjo2CPR1S3sTo4/M5na/F4m
         xRQwvTNbuSscBhL/AdwaV1K2DYc89FkcsOYWEhrwE+zoWc80gpmO2qG8IEEs6HczsAso
         ISISYzfaRFmHIcXrK2LhYI72X78ayGAldejHiT086zwtiuhHOEZWbLXWG9GqHGiEAQqk
         UQ0Zhoi+JpWiBGjxYmmBGqAbojjb96/KyRgV0/xZZuQECtuAWGIzZcLo5zqg3/H1SzeW
         EIJkHjVhNEJapqtoRYwPmUVXtsvdQhDRwVZ/UOZ8/fvOJQRT9CroLDmmm2l8ti1mMWa0
         SYWA==
X-Forwarded-Encrypted: i=1; AL+hErHpOQkT5dOdnSAbJ04DqnfQSpsYcjbHKpAfIXwx13C5Z+4IgAlXKcockY85q9RZ4JQDwK2x+PT5y8Ib@vger.kernel.org
X-Gm-Message-State: AB4q+uFg2hkhftyS+2utiy5IW5g8INryjCjPdrjqROIqZl8uB14FaYCq
	+j197alBZixhScrVww4XjdW3afvWxnJkrxVHY9KSVy+BHB6m73fA2lLQ
X-Gm-Gg: AZFdTZexMjOih1L6fwiMS9U9vsv9+H1do5hIxzqnGjlJzzFf0RRLqADnQWOUCgaD50K
	iOLb9x0quPW/YSxSLAz1T6mF9d1LXtpA1il44HvfLSUwx+9K5ro16Az7Q269HuD0b/7O8T/BcPL
	M2LlDojpJtriw9EZmKcgq25EzVhipgooy9wbqafsdZfGFVsz7GntZVVXSgQ+F/+eDofagxdCUeO
	VA+x/wh/2QhZNPeooPgwBmmJQU00/kZpycqRPXRjeZK4zChLQ4OAodnMKq8UBqgt09YKAajrb6p
	bKOYP/XQ4UO3w5zyhCbuWoSuGCyWLyTdJoclXyJuLSaZKxWz0EToHPvPgdd4HTFf4TJaBB0qnXy
	IUd4UdJ3oWyfoOor8GbFFw570UY7zOFCxjHuaG4SIu3Zl7SFRhtIiL68gWFXeJgxoESKXwJcHtY
	GGPnd8l8h1GAnPBulrKoLuQD/yq7FV/wwHXIMM/kDhxMuGd16x8OPxfv6jhj+3MbIckSHwKFuRJ
	L+ZteDhdC6l1tpdRWnqNEf8j1EO2AqYvYi52PEdnndkevOh07MVUWaGQlIVCd1jicMHXRpgOpIZ
	PGhfI0p3dvwgGftuNN2xAwAVxeMIEYAVwpgApFZuLel1ezg4FkjmPWnplgh8
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr281147275e9.16.1798549419687;
        Tue, 29 Dec 2026 05:03:39 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm535589995e9.3.2026.12.29.05.03.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:03:39 -0800 (PST)
Message-ID: <d0fb71dc-ccdc-4625-be9c-079f05b46127@gmail.com>
Date: Tue, 29 Dec 2026 16:03:37 +0300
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
Subject: Re: [PATCH] IB/mad: Wait for agent_send_response() before freeing the
 agents
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Doug Ledford <dledford@redhat.com>,
 Christoph Hellwig <hch@infradead.org>, Ira Weiny <iweiny@kernel.org>,
 Hal Rosenstock <hal@mellanox.com>, Sagi Grimberg <sagig@mellanox.com>,
 linux-rdma@vger.kernel.org
References: <20261224205426.1878905-1-omermetekaya0@gmail.com>
 <20261229094955.GB20225@unreal>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261229094955.GB20225@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/29/26 12:49, Leon Romanovsky wrote:
> On Thu, Dec 24, 2026 at 11:54:10PM +0300, Ömer Mete Kaya wrote:
>> agent_send_response() looks up the port agent and then uses it without a
>> reference, sleeping in ib_create_ah_from_wc() in between.
>> ib_agent_port_close() can unregister and free the agent in that time.
> 
> How is it possible in upstream code?
> 
> Thanks
> 
Hi Leon,

ib_mad_remove_device() calls ib_agent_port_close() before
ib_mad_port_close(), so receive completions are still handled while the
agents are being freed. agent_send_response() doesn't hold a reference
onthe agent, and flush_workqueue(port_priv->wq) doesn't wait for it,
since completions run on ib_comp_unbound_wq after d53e11fdf053.

The window can be large on RoCE: ib_create_ah_from_wc() waits up to 1000 ms
for the address resolution, and the agent is used again after that.

KASAN reports it when an rxe link is deleted while it receives MADs. For
the test, added an msleep() to hit it reliably and disabled the rxe ICRC
check to inject packets:

  BUG: KASAN: slab-use-after-free in agent_send_response
  Workqueue: ib-comp-unb-wq ib_cq_poll_work
  Freed by: ib_agent_port_close <- ib_mad_remove_device

BTW for the mad.c fix I sent, the syzbot report shows it without any
more delay: the handler had just returned from ib_create_ah_from_wc()
with -ETIMEDOUT.

Thanks,
Ömer

>>
>> agent_send_response() is only called by the receive completion handler, so
>> flush the CQ work after taking the agent port off the list.
>>
>> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/infiniband/core/agent.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/agent.c
>> index 7847ede210bf..7a5fe4b61c7f 100644
>> --- a/drivers/infiniband/core/agent.c
>> +++ b/drivers/infiniband/core/agent.c
>> @@ -222,6 +222,11 @@ int ib_agent_port_close(struct ib_device *device, int port_num)
>>  	list_del(&port_priv->port_list);
>>  	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
>>  
>> +	if (port_priv->agent[1])
>> +		flush_work(&port_priv->agent[1]->qp->recv_cq->work);
>> +	if (port_priv->agent[0])
>> +		flush_work(&port_priv->agent[0]->qp->recv_cq->work);
>> +
>>  	if (port_priv->agent[1])
>>  		ib_unregister_mad_agent(port_priv->agent[1]);
>>  	if (port_priv->agent[0])
>> -- 
>> 2.56.1
>>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009394;
	b=FeFFUsQTEPmealK4Ys67WinT9DGqXwpyPK1zDsGEqLggLlB+h+4HFStZwtfL1Voko90I
	 9MOGg+KaEpdxYnLTHnTQe/F6Ew4AKYDn39t38ZFu/SH7ogch2b0LaUc6Ngs20Ffxw667A
	 StUrcu3MjQe78M/N9VC5voC3N8Mo1rgrK7V/5klqJQ5bOOEPejI7dXOpGr6sUPohwZ+WE
	 DFMXtoLFNvprZd5cI6n9e6VELbBxiekpoQW+69pyOpU69hQfa98nuQquPWKV7Jw4hOebV
	 L5UHM2xRYS2U6pe7Jy06GXqxRrOSwecPnoUN41cwKA9H8b/IO92fBj9hjWAXFKFyZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009394;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=fzA5bHK2DQh+R1GQd4LzV4HVHirKVmV9YvSO6+FcV0hlXJmK2pqZp98oKw8SW+amMBRa
	 anSTfsomc/gqVpnrtAxBJWcZwgbVF3UWGy23yPO9vTn01GffvEf7eerqCPWSOFnP4XfuJ
	 ski7jgoQm0u/6+Xk/qnOfW/1yZepGiYP5TfcQTgTWSSWt4PFvmQHn++du0H5LpywMpKfO
	 j0MQG++FfahZAesw3BFIdHx8vv3WAWf2au2SNWSEMT2WPFNJ6ynZh6OxtZvIzbt1J08Dd
	 hzVW8IveZ38lvAClfXa2xE9onLCLtSTG+gQ3KpCu7NU4XMA5uU70Zal5WYsWUc1U+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dr4JOjUm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4662606A33B
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 17:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4662606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dr4JOjUm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797009392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=dr4JOjUme0HFkFTOFL0kg7HSx9uRL+/usaqnvlySSq5cBzouGLBDqSq4Harvwr7pwHZNzr
	o5Tc6SrMSxio4cQgN7tvlLTk9LSuuxtmKHGwH5QSN9C6MDXFrlnRpEhjM26tMkju5xsj8A
	50R7lYe++ll2hpW51mXgAGiTUkFPUIY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-125-mIonqMVFNKO2XoO9kaGlnA-1; Fri, 11 Dec 2026 17:16:25 +0000
X-MC-Unique: mIonqMVFNKO2XoO9kaGlnA-1
X-Mimecast-MFC-AGG-ID: mIonqMVFNKO2XoO9kaGlnA_1797009384
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso886845f8f.1
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797009384; x=1797614184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=PXnHY6MbiESmJxM3DIqTCNMsWulexnGcwzJEZu2H/L6JpsnQn7BeFtqiE+tkdOOHtT
         bMaI232p4caGfWG6vXSdliOIUpxDG2QDNmTxUVeAwiC53DJvrlPDBdJKwFAa/AdmESGz
         jahQyQttNYbDymbmKZOx340QxSWPDzqMUo8UbhKCCc4qIbFYMRAsQEDJ5kfvgYnTCBRU
         TFSPVporrp960p9sKP/pDv8EgYQLWKjf1Q8cPAr5cKMlRrS1g1H+SZwqFHU1008T5IPB
         UmBIaqrx2Ze+ZtcKs7N081+zcL38QYAJCKKhX5b78pQjzuHAQGL0jbOwhtS6kDVLe8es
         KWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009384; x=1797614184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=joL5Y8jtUkfaxIOPxxfPOrhNOoeVRsd4hy1unxqHQC539abCF4ND7IVEUU9ZACHqUx
         W+y4Hbwr5O2KlkOHmH96bPM3QwmB2Mypfnn/tZC65psbv+x4ye+YC37h4TNsy8s3Cj2S
         3t6RTM4TKji9r8h1l1gtxWUWzXCzXI/iPD5OVOjGWGr6GDleMzcBf2JL0wzwEhESYCd1
         H/5WYyWso6N6KI57Ywn+7nbfxL9WXvh982rCUWQYZ4F1IUvzbIxK80YzRYbBUGu4xo1H
         23QZB+dK5eIFzIrLbzU625teLklXC/dJBCf67VKYI+eqZWc7RAtZaR9UipTA9CSwYT6b
         xj2w==
X-Forwarded-Encrypted: i=1; AL+hErE3HqTQpOpImw14JEKmIhGiT3wGaVW5toc4U+plHP3J+3neSq9CvtRny0Nxmf8b7qP2SmazUVL6i8cK@vger.kernel.org
X-Gm-Message-State: AB4q+uFmmRJa77/nDL7U7neu+GuZNuZA4/+40cZJcnCto5TvVG9XN2p7
	JmAw4GP7QqYkHoH9wK8e0VZm2yjvE+23k8LE2DHKTgw4wpx3t9VzYlgNsg0zp0KIJxoMQ1FaDPX
	GgY1mg4Y1rKAf0HmLnQtZ/ssjMbxK/d9OnclUyRK5yVXShk7gPmpJbGhsZBTsiHY=
X-Gm-Gg: AZFdTZdxmhgioMBNeVQUuwORzcMKihVO+R0CwyIpx7drixhaMGBUhvFK2XHYJHmdJbk
	yI3c+3Ttk+P9wuz1nrVwTGwDayi7MQ7Q/8/SCK+PoXUegJiy5ce1uJD2X1cUo6OdwokYZV9g4Tv
	BGI+H9RxaWW21ytrRIv1kbE+1txnXMd3YK1pBNWBFytMCR/Qibhq6IlcE7lNiAaP5slyyhGgmcF
	O2YFwmpv8TpFMVXSz01Q+K17cMa6+OhofgSPbYkrV1sniOAJ9TQ2aY/4yO8/2/weqGLybRHV6NT
	w0gAPyu3mqmWk8PgGz8AqkdLKgjTQ/FJdxG8Zf2W/LQjYZp3GjaltochEcprGMB/AVNgd0ySDCZ
	2sknD2ljRPm5me5e363uFYm3LZNpK2JVDdjj8MKfWZ6KJ6z7jUeJLoaHXz3JWQOkw32BLlqi91S
	tNsRxo3gtVEn9wK3yhdhXZtB5t9P6jTVVjdQJg71XjKSUL
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593141f8f.47.1797009383977;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593090f8f.47.1797009383592;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm6033726f8f.40.2026.12.11.09.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Message-ID: <f841ff10-27cf-4e61-bd3d-24e66f40e8f4@redhat.com>
Date: Fri, 11 Dec 2026 18:16:21 +0100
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
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: patchwork-bot+netdevbpf@kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211103028.119482-1-antonio@mandelbit.com>
 <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 18:10, patchwork-bot+netdevbpf@kernel.org wrote:
> This patch was applied to netdev/net-next.git (main)
> by Paolo Abeni <pabeni@redhat.com>:
> 
> On Fri, 11 Dec 2026 11:30:28 +0100 you wrote:
>> Without cache injection (DDIO/SDCI), the first accesses to a received
>> packet's headers and skb_shared_info are DRAM misses, and the
>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>> them. This caps the packet rate of a queue.
>>
>> In the linear striding RQ path a packet takes one stride and the device
>> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
>> strides ahead is known without its CQE: prefetch its headers and page,
>> and the line its skb_shared_info will use if it has the length of the
>> current packet, as in bulk flows. That line matters when every packet
>> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
>> 4% without.
>>
>> [...]
> 
> Here is the summary with links:
>    - [net-next,v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
>      https://git.kernel.org/netdev/net-next/c/c8324f589658
> 
> You are awesome, thank you!

FTR, what really happened here is that I applied the v2, posted long ago
before noticing (the identical) v3 on the ML.

The bot got confused and assumed v3 has been applied (way too early).

Hopefully not a big issue in the end.

/P

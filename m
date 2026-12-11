Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976878;
	b=wE/DisLCJu+zE8jMlU016GR2LikvgMJhKXGKkZMmV1WiswBNE5170P5tuhNbZ215V2sX
	 g69kttcTy7pl6ZfeGfw0AaG2jUECUW04VVDML5sg6UJFAp0RurYfGf1OU80F9eFF2Ub6f
	 DtmwfB8Ey54pp1O/0QXq29QupsRrBS0YTNpUiTTzGRIZHWWEamrJYtIopRl8wJzlKO+jq
	 OZEs97dBqZyFxaGlvIw2VI9RWIpsB97Cjm8tIleBZuxrjJNhQFkl92wCHuACAYQR7qskA
	 h6cfFVzEaVweMPpZUf6xbD2Z4BOsugC2aVIdXHpPVQKBmwWaVcLhuZjBqwoDqF2dT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976878;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=LdU9UxieFAcCI3PC5BRmHk5muOImeKDoM8lDci6d/V5PZ8aPbRg0FOmZVORBFVpjyVEB
	 USzirASij36UdfLQkl+cNsVH8/f8cz5OWmrevOcx7wxh1Ydpm9oefj7fVuNe50zj6XSTi
	 cQnGE4PEjd4AhbzIXHgcQ5NcYIcKHZLJoXgKMXDMn+/bxtmhvqSLf55D7DCNcrZDqfxhc
	 8eU3tWOc4rnJbBW4o/hfiZDKpu/VP5MWMcc+TzfXmx5+6KbpxnMWHI52XUfzcUNX7KFA1
	 ZEQJ7g6PEU3WjH7Nb7Al52+WKkYZW1x9VK3wWbV4lO+VwiJr0Xv2PcF52VUBNVXVhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EB0606A325
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 08:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EB0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=PzW956DR689tOiA8mRtAnLI6y2/cT14Dip23WaIVd02oVxDa0e6tc4L3CHDmK1D6ImYi6r
	AzoFkm79pR6mLniPNlwXqGc0KYCGeYlysnePkergVhiRC4/CRV/iOCKn2f3gnBzTs84KbZ
	k5r4ItWq2jIeoQuzUfDNgia5C2/7eUk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-548-10mVyUFDOnO11xcTtT5Rxw-1; Fri, 11 Dec 2026 08:14:34 +0000
X-MC-Unique: 10mVyUFDOnO11xcTtT5Rxw-1
X-Mimecast-MFC-AGG-ID: 10mVyUFDOnO11xcTtT5Rxw_1796976873
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso294590f8f.2
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 00:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796976873; x=1797581673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=OBWwiaMMNvTJO32sMuEugLCslSBVi/1ts39AZAItBbAVzTE4wEr9reeHdwkuD2OUFi
         HxiWaiZzww++Ufm6dGpw6JCXLY2c8zzcKVlUeUh9wSS+v3jitlDG0ARTIDAr27bOixgK
         hPGwMuCG1LDytjUcvW+TDxIcvpv1j7wtq05HChCYdB/ZAg9AZ946yn8K+eKeqBvI9vSQ
         wg24WdYT3KwIsvthaNiMaRgt5fTT5OsubS4LgrzXmKk9v7LtwXh1rnsGbR2WzJi8Z/+0
         IqPk6c6tWKLYqAdbe2dRaLq8CN427gggE9jTWHmjqyDqRmjd8f8UYh4gZR3+G2lnaDjf
         DNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976873; x=1797581673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=UM/3eM3ezDXIMGhXVgK734+muDI6xJQZ+/d078qugYfRjmm3M/gZdBS4LijYP18sHI
         k+FfQ7/sEOluMb3TFXpHWEvl3mJmo9oa2UqaRFpVNcChmqOHeosUuZBGa774nqs9nX5S
         EJi/lUb7v6sAAP1SCWvQcoO19S1RebdsOnRzEKVKZqfJ89GDLJO8R/GLddD7mUVvtXQ6
         UruQk3FLAHGgvrcxnSjSEkj6v9pAXtI+yitY69mIjhsD9QhPQyfv3Y5rS+m4Z4QIeAnn
         hAueAVCMqNde+6613fbwACUptUxagMb5L9OBerSJkgKXrtbGpaS2wBNYhnxZuqKls8Bu
         wgGA==
X-Forwarded-Encrypted: i=1; AL+hErEjW9V8JjfQQ/GKcadzpEKu9lBV/3ULDeCo1kWtnZockcejBKZpTo66t1w7xxWnMU2QEcIFLESJHyEv@vger.kernel.org
X-Gm-Message-State: AB4q+uHRV1uJnPNklczppzVGEiiRSCc++5YQkSq0yywYGHWJGsw9ccOy
	OJ0nMzaXSkgAPfDbDa8/D/bQMHZtWJz6708as8hWTMgs/iTayboeDV7mj/5klz8FbRJgUMdh53B
	RaKkswidHO9nhvaTHchUWON5yPhb7qWN/ksFSCMVdoF1Nd2OdRFr+YNheSIRVci4=
X-Gm-Gg: AZFdTZfU5wWmJ5k5lD4nfUgfUM/GyTH6blkUsmfKB4S8jRYO73FgSSGEAtR13w1xovT
	KoXnOfSx+IcJDa2sEUznlG/mDXwXO4+hjv00ZZ1A0P3AugU3ang7PROyYZADAjBbwxFhRJO7TFg
	TAArBqM4adFgzhULGatrfO1AfHGA6oHV6LNz2/z5xl5y8Vt6Ytpg9fjrkNkqvZL00NUAZAlMhw3
	98zxO1JMvP9HcDNWrdcC/URVTGkqon9A2KbL8bez2C5K7em1AHeV4ObwbyCEVrLDGkIULljxISD
	6YiUYF8V+HKCWRnFGIhL04chJpgv/J9PlkngCppARxKnqtHosvjDfFpPbb9FZNZ2h9M90AGvL7H
	K3kEoEUX7VTVZr7saDoicqLEm0JwBLpJukvCuh7qz9ZAVDuZiihfDScLwgq7idilcc8JLpwGwbD
	Q1E+4ba4Z3CkgUnWGNFkxWZF1CmaX2urLqufsTnBb6G3J0
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469217f8f.39.1796976873502;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469139f8f.39.1796976873035;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm3591890f8f.53.2026.12.11.00.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:14:32 -0800 (PST)
Message-ID: <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
Date: Fri, 11 Dec 2026 09:14:30 +0100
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
To: Joe Damato <joe@dama.to>, Antonio Quartulli <antonio@mandelbit.com>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 22:08, Joe Damato wrote:
> On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
>> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
>>> Without cache injection (DDIO/SDCI), the first accesses to a received
>>> packet's headers and skb_shared_info are DRAM misses, and the
>>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>>> them. This caps the packet rate of a queue.
> 
> BTW: I just noticed this patch was originally submit over a month ago. I have
> no idea, but my guess is that it aged out of patchwork (?) and you may need to
> resend, but I really dunno.
> 
> Before resending, you may wanna collect all the tags from this thread (esp
> Dragos') update the commit msg to add all the tags and cite the various
> performance numbers reported by people as evidence for getting this
> applied.
> 
> IDK though maybe the netdev maintainers are just waiting on ack from some one
> or something? Not sure, but if it were me I'd probably resend.

We are simply more far behind the PW backlog than ever due to various reasons.

After a couple of weeks patches are archived by PW and fall-off our radar. If
this is still relevant, it need to be re-submitted.

/P

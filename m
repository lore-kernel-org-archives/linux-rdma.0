Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936926;
	b=YO1q+ewi16tyTvWoxEigMqZgA/g8drJP7h29s0q7VHFkn8rzn30hxMc0Fdwqg/H3mGQz
	 wdb+sGXxblhUFvi+iQX2rq2lBgcWctgFg3n1jvOtdIjp+yy6dUfrtF7dnjAveA1BDUyko
	 coh0lKObhBfUBK/EUNJls0HA2hf8KPONnQCXm1KAK19snd0FRZrqb7yTPS4Zfiy8kkIOU
	 +RAedvX+v2DBfYJ6T/t25dxz0zpJbLM8/3dhXBeNfrWD6H2etyLQ3Am0957abyt0fjLov
	 PlAdMFWOecDUIBO2XB++m68HQP5Hg01NXQnO7svLhe7ZePWSIhyP+lVRj/qlymFBGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
	b=IpzcdZ73h9AMpiboKKjTOxNE4CGkjBnMFvQgic5pyD8J2EQs1m/eWOQCZELXkRfvDOuD
	 9CJHJAEYmwMmGlA/kCJAZ0LGctJxeojiqqt1Enmqs6rDGtsjrzNZwJyHwpeuLN2+4s3JD
	 MdDDX4n/P77GT3OJ1zLLhPnVGuDaB1+c8I7C+BKSg7ozERAE7jQujWEErz/1MlkUV7HRs
	 pHcwiYtfP1g4p81OFsbn2RXjq8Ky6ZJH99xejILEw6RuDoBxB39oEvMA/bG8fJQgCmAhQ
	 lRum5IjAAqPjvoimfu9/ZKqxKBaMdGdR18Mh47vJg0VSHnQzqchlBxdFXUnn8sBWUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D450606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D450606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso50202b3a.3
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796936925; x=1797541725; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=b2D5SSMC3OOFj5q/DSjfnZF/MMQGhpfn+xM7N1Lt9/uhwY0eVfHCvubIfojLd0+hq8
         M3uebYR/WDntmv7/jl3Q3k3B7/2NFgYZAHB/u9EOSP+T99TXHVV5tFUmmZP8R3Q+pU8Y
         y+olitmAH87AZFkWwB/8K/sp/ylu3Tpd154P/fTub4kq908M9NpuLLVKPGEM0YIypZti
         Xqbuq0EmyApOGDq58eB+tMDs6569u5EOXIvthsGZxiPNeJ+Rjo7ouqKbRxgACa0I/osA
         udM2k893Mc7tu7YjskMgKSxE2bVzyySM+yynUMK7DVqPSfT8tbGi6JPXZu8kUoM0Zl39
         PsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936925; x=1797541725;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=g7aeeGoJyHItmOgOgj92Nz3Szbm3mX5LA4i4xbpFFJGvqwuYRukdU2IncmNXgef2e4
         u6ZZ6Q2n/w0mZVYRcm74XZdsBP47evqZaN67QgK4p6U2PitAkw2SEFQIyELbHTDsQdvM
         zCg/2dL8U+MVh24CMbYBKUm9W+SZj10XrtQTl8aOSoKsS/A/pBLwP6jWYbBLFbHOP0Nt
         iQUHeXRIihcUvLTorEnlEbGdv8O8Hu9NBzpXNC6TJxId9eI+O/5FCnfIaKaDGcmpZK3I
         17m9iWp71npW2ck8+1kQq3aD5oVzeJFbwinK1y/OQgpYzXhHdAYUCuT5BeHiupZt3OGw
         2nzA==
X-Forwarded-Encrypted: i=1; AL+hErGDyNOd/cS0SPUuiPit4w8dzL0qOCphoJcBoFB+dg3d3VTWRviLnGCohZMZmK1RzJdG8+apnU47GVN/@vger.kernel.org
X-Gm-Message-State: AB4q+uFL1Ds8kEpd+b8R3xAFAGRVNSwOSi6ub9ueS/ywAsgFtYHVQAHC
	Bih0q3QVntxhBbU9Hhw28ZF1YVc1L8n92bauyuNZedkMZI20Pnb3ZMDiWXbSCy9BCPc=
X-Gm-Gg: AZFdTZcTXo+pl/X49bPteNHXzEwDP6rp8CkWruqW8KnUS3ZolgvG9HQb7wtGWbxbNOS
	kW5d7KgThv4V52oqyKppdbtAZXiOFpgTax9n/zyrlP0lGWE9kM65xsycc5FPd/j1dAxwITIfRLr
	2TSiz8hlwDCzCqNn+f2IZaPZPfyPQ4PesnPTBr8NOOuXA4CYM2K0J35HoI8eeXU4TLsuaCKsORu
	di8ea/+WNBsxHdAl5w1Qsa+wodstgySpCzp6XPoMaB63Kt2XnnFc3far3dmDhgcaiefBvYcGLy3
	Ru+8CedpeqErqp9QPJ6YGK4XBg+C7R1zZaaCDInPRP0bgXMtKbdT7MqVD/rAnlQWnDoUVOD7uov
	hdo8PJWl5iYWs1Hc66YRQfcsoMWe/9yfQ2PkCZU8zrgarT17Sdqdr0EcYz8yVGaSPU6jci8RRmd
	4e2LmgBzI4E+5d5jnPh782IVtQR70BUjxWpu0mlqO8dx/zvGBEziecrrdoKlllsLA+ckmDtSL72
	IBf/qf3CHZF0nOTNzZD8oN2xIORegFfuQ9uOV6DqVDDt26bGBulreZ3h2mBlH+ueF9wj64Me7V3
	wlcQhRniGGDZSgKis7OYZ+SuhslzhLXmbsfECj6JJAE=
X-Received: by 2002:a05:6a00:2d87:b0:8e1:9cd4:ce41 with SMTP id d2e1a72fcca58-8e7c40b8f15mr745728b3a.9.1796936925195;
        Thu, 10 Dec 2026 13:08:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:71::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f41bsm155280b3a.44.2026.12.10.13.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:08:43 -0800
From: Joe Damato <joe@dama.to>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
	cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
	john.fastabend@gmail.com, sdf@fomichev.me,
	linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
Message-ID: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Antonio Quartulli <antonio@mandelbit.com>, netdev@vger.kernel.org,
	saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
	leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
	sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>

On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
> > Without cache injection (DDIO/SDCI), the first accesses to a received
> > packet's headers and skb_shared_info are DRAM misses, and the
> > net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> > them. This caps the packet rate of a queue.

BTW: I just noticed this patch was originally submit over a month ago. I have
no idea, but my guess is that it aged out of patchwork (?) and you may need to
resend, but I really dunno.

Before resending, you may wanna collect all the tags from this thread (esp
Dragos') update the commit msg to add all the tags and cite the various
performance numbers reported by people as evidence for getting this
applied.

IDK though maybe the netdev maintainers are just waiting on ack from some one
or something? Not sure, but if it were me I'd probably resend.

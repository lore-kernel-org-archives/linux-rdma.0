Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523575;
	b=qRblVY7eOvqPh9gLjZcnHxCaNyz9vvq+ZkLsy2UJ+Ri+lxKq3k0jZ7OHp++DBW7f57KK
	 1fhu+a7KhgdP4rIBptXq6+SJuW3E/zWZnLJOpRuCUx5AY6ZUKWe3bvWGcFWlnkRR88FlF
	 +kfg7G1EzoTT7HwrB7QA+3vLpyDZEMeQdc6Bmjy7/pMsjn0xVGiPcgHwrSloJoPx0pQ4Z
	 5nkLPHXyPjKjzmwVFZeVEBTGe6FZ150rQFJqq42KTemDqZbZIKEMYQTSn0pUqvAZVYbaI
	 Eg0+Plcz4kGVuknSUx76LZtUqSZDRzvVT0Z6+L6MS6zIspaLPuDy4Gq6w9Z96GBu2Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
	b=nQT62DT5oNsd5ehY0q/UbvhXZGfog4it9Zdh9pqSRho9ASEtVXocJfTlQ7XqwooX7OL+
	 m6SPaYK/8FCFYFkkexR8/D+hxAn8yCLpezrK0oFhq+vxjDpFUC1r96HVwKmcpkSGa1UPq
	 wPx3A0oyTsYvhOBFjz40+iAvR8Z/svyjrB85vQaYUVIdB53Pbghzwn+MfOQQCYZ4yF5V1
	 MKOhz9NM97414VE9mmNlwGFjCW3N26Lo0NHHhr0Fucw7gWM+b5F6z/3vvEZ3Cwlyw6LxD
	 6fi+nJjsZgcD9b6AkWr/CqKGm4KbrmUlJHq/K1oScylj+mWVUeBZZBmN8b/4p4M5JpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XXn/Ext4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A0D606C246
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 16:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A0D606C246
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XXn/Ext4
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-50a5ee7e950so478580fac.2
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 08:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523574; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1XaFYVEEAVWrE58OSQLA2sCgYisfJOJ9Y8nEm/0PN26ANNiUroQYWHOm9wc6CaSMb
         wrJvjDsXrNKovlN+vhhoggI0hqMweulAQBEjkfcOr1VoyRuVeGXVbDrJvG98tASZTJrw
         gJyuhDKUaXGNFdwOhX/YYgsXlR9HMts0mrtdadCyUKkxwQjAy8XmD+hdNmcip7AGcYrp
         AkULgGAivOTJ8+g7TswE7x8oASiBkYeN9ZFc48lhsDB++4/F0R81qTWxIX/D5j6lHXD9
         YMDJDR2oQYlw8p/v+i/KoOHoj0eJHNI6AOVhHmDH5j+HzicYMVeTrUz4KBUVBBgs4c7X
         R8IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        fh=LHxFCNFVPWy93H+AetlTUghTLwUSBfTAnwVWu4LZeR4=;
        b=jc3d1rLtAz3XmAJZZs3l2YCqTUpuOUFOUBc2FnuMDnZ1zl93g6KHlYfiAIX4YsEd/7
         If1ITcz9jH2Bivl7beVhLprXpjS3FuJMimrDMyJY8NfTWwKEzVbj/6e1UxmMrlQwheyN
         fTytZs0/s6YTPcNB1wGMWZ81eqNuz60pjgO8qqWTOhe13qVFg9vqS78cvqdby1jIUCcZ
         Sn0jcdiPcSNDNPiVY3753QwIqMJ7nqp2LqyJ3Sf5RMz2UG3yYx6dHDJQom0KF967BJJQ
         0hfVPKrIC6fINXFi6JniXE2bEOp3VmzBR2TwIWF1LsmPj35WlEpnSpoE/ggej5n3EEgu
         9DJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523574; x=1798128374; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        b=XXn/Ext4XzpupLQa9T9c+5QfFjCWOIGcHPmizT63s7u3KQw610qnwferS5je1zDb+H
         RdR02OfVGYvEiTLmZXQHjHokUkjDRwHGkn7c+b0n2fsF/1pSB1WbDhJZhb601LzpTMir
         w5uqm5067tXqXAQzPtk7s0bSGxU3psrhA9d59uAZE2mrDvC0LMbTI9x7UrTFROSpJJWh
         2zYsf+KlA5cipZpZK59I+OivG7OvI4No0HdPQlBTMQfltE/W2h2psOlC+FqGLn3SKavu
         16l7Afe/EtfMfZcF5+HQLlHXnX6e1QXh0zhtCWrRwa7b/OvOFLW6UoVaDv46tjCp8nwb
         fEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523574; x=1798128374;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        b=BToHScSqDs+XOhb0VfSvEoyFsZLaUhr9IjuMnXURmjS9A89PEoUGRKOz1aMgTQRF8X
         HXRrl83CkZSChBpod8898cmPbBKqN0u3XEh457YbBCNIPNhrq0sEaj+oapcVp8fQEox7
         31kWK9Gk1V/lU+sWv5f0pzhlbfQE1C+em7Qh8UMPtmPM+uFRzbhFLd9eBT+5wPa1Imz7
         MWZw1C2FMwjCoiw9ZI97Nx7fOEOvumFs88gdJab8hza6JZd4+QXmE1YfR8GssCN5mxQU
         hqXRta+fDSEvIIn4ltVIGJcrXrh53FFMtsdpp+PAPM5DIBpdefoWov5DALzW0kjgXj3l
         PNlQ==
X-Forwarded-Encrypted: i=1; AL+hErHF6GHwBakGXa7ArVZyMOpwRL34qbJVZzDsIccCPemIajYbCcMDdUzGRQWogVvU2WLbWiCdajkl8SiM@vger.kernel.org
X-Gm-Message-State: AB4q+uGkZfNNekfzBaZOqvxWR8EKllwSt4Qn3wy6b5MHlEQjKeHIlnWU
	ttpo8ka7fSKS4d2D6hzfg0YCjCaLFmH4oY3O2r6tTCumeT5X9R6J1X1AVEUYCnnEo8joTWUAvy6
	p5/olL+Z6ZQaHZ6JUP9JqR37LRkFwTTI3HUVuop2j
X-Gm-Gg: AZFdTZd0eYYKKWngM4SsIU71whSa2n7oBFcq2/1l+GUSUVMcu6RFKRjamN6GLSqGunf
	8pL6TtWWLm33sw8tld9lFcufR71Mlvx+fTN9cIoYN2jguUWn7kA7Ls87on5Mzp6vfBTpiokss4n
	G8ZjebLwoVNM8RD3X5IPplKktopE7jfdYwug7YGkIt9pzJSTYUCF6s5Uww2QwL0/2RVmxbdvUeN
	4MBmsTELYa6neCsBXjkZHHNUtRV5wgwEfK6UIkM2mVwPn2t/JKfYn0CZsgLlvMLlie/ku/1Xnv/
	oEzgoZtYw3b6R/jQdiSuEmzc5bTxfXrXxRi3F8zM7JPwWNc+WSKMokL6B4z7XtHhVXnawN086vh
	bSsMf3HPmHrtfDw9OZDSWJ/SOETd3t3BQBrFv2e9QPw5Lv8RWf8O4MgM3u6URAXvoufUjU31vmw
	2N4OEBFo5hGYpK8CyHPLyosbAalRj7SDADBaC5jigageuxwGIde5Kj
X-Received: by 2002:a05:6870:b0a:b0:4a6:dc31:5301 with SMTP id
 586e51a60fabf-50c8db4552bmr1668138fac.15.1797523573541; Thu, 17 Dec 2026
 08:06:13 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com> <20261217142100.GZ32164@unreal>
In-Reply-To: <20261217142100.GZ32164@unreal>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 17 Dec 2026 11:06:02 -0500
X-Gm-Features: Aa3M54ol_wZqqKytJYL1m0r55JKvPPsHnh0GTNj5qpqP685jGjN6I9_4BJhIA7k
Message-ID: <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	jgg@ziepe.ca, tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	brianvv@google.com
Content-Type: text/plain; charset="UTF-8"

> Please don't target RDMA patches or series at mailing lists outside the RDMA
> lists. CC them or add them to the To line instead.
>
> Thanks

Okay, will do, thanks. I was curious how to handle this since the irdma
patches depend on the idpf patch. The idpf patch could go in by itself
and would still be an improvement, but the new events it sends would
have no consumer until the irdma patches land.

One complication: the idpf patch depends on idpf fixes that are not in
the rdma tree yet, so the series does not apply there today.

Just to confirm: should I keep it as one series targeted at linux-rdma
with iwl on Cc? Or should I split it, send the idpf patch to iwl-net,
and send the irdma patches to linux-rdma once the idpf patch lands
there?

Thanks,
Jake

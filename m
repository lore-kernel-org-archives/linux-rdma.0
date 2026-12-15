Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324843;
	b=sRVSqIsxAIjF9H+ACaExRSXmEQE57x0obt+r/VUzYKVu+jjadOPBxClRWjQKYzwZzOdn
	 4SsQUkoO5vPT+sAt9/7fjiXlvbcHXzt0CoRfP60XpuDwTmsosD32N6mn1/ybnrSYn1qWL
	 fw6fKPi4t3qGdF1PeuGxXoj72LnPirq/+8mwBpJIvp9XRguAbhTfiBirxaq56ESO2bBPX
	 F7XJLkOIXxu8EXW6JLz1cG5KL+qIx4wWa6C7kxiqTmY1Qg94ukq7+b+vEE92Gx844VWhU
	 m5NTo5cMIXCQZLk8RnTWtu3UaHWiJm5wEDp0wZ2mjl8+Nksc0kqMMI0QhB5jyO4ExKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324843;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=eyqC9I2EeiMO7buwannSrkJVLERCBYjaGsTrHhySjr8xhJEZKdHGS+Rc8UUOOVied6hK
	 7Rz76fsqaQYNJP5w9SvxIqfZxDeWYdkYng4srybgHGW7yqcVl7j9MXZxzztA/KOJEKru7
	 fHIxnh8MOdhvnpQSt1HYbKPTNADtptAH/44L09NKrj1b8u/2ohSGtGADldxqqvukJ7ADo
	 RN+9WJyPWcTi7qHCQve4vfXYJ4D4rXiFWaSkNsgmLqOvWuSUpU+WV6jfTrEynWXKrLyjv
	 jRThdcfHXcpzA5KZFWB1ksvSO2XVXcS28NsQvjBg1VJ3+z/eQuNXCM4KMiozmfEunNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ikricyDD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tPqVSCCO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D7606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 08:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ikricyDD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tPqVSCCO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797324841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=ikricyDDkDk6rLojgzD61MW7qrHkPm6wQNSMvmm44eK15yFt9Igi0abtkKO9mDaXoVTITg
	tS09XtjzuPRNa1BQL8AMreKmLN319Gzcu5mD5EHYD5xdcBXmjnQEmhE0iwVgadIPkFSCSl
	F0AxB3Wd5WyAi9ZchX4Ccv/qNWGfDE4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-685-JPKUNS_ENiyW95UbbBLaYQ-1; Tue, 15 Dec 2026 08:54:00 +0000
X-MC-Unique: JPKUNS_ENiyW95UbbBLaYQ-1
X-Mimecast-MFC-AGG-ID: JPKUNS_ENiyW95UbbBLaYQ_1797324839
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso382957f8f.3
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 00:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797324839; x=1797929639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=tPqVSCCOKzi4GR5mVpkTk6UiR4pBjAgYqjaUnyIz/5UtsF8u/wflhcZw0S5nux7+Y3
         sB97IzoLxrCgpfIhdZFCO3FXZYUfMSS74/Qn+1nkfNNTeGALwXUYCSxyYTLNxJy2q+Nx
         soC9/zcy3AaJMZfb0B7Vc1PUoAzfcmPr/pQzIwAa6YDaeREUu/KlJ/DkTeg6bBI+ZUsT
         NqFJdqYJ7pO+WqrkfLbGMOt4lQc6UTpxOJZ0+qbwyWOZLejztuE1xEC7jGpLgmDf7BtN
         8D5pV/UWRAakDrhO65mTuuu8LiTznBmtjsLhouIzAN3jhn2hF0g4x4db1he0OaHp9zdO
         IXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324839; x=1797929639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=a02tFiKIm5lWafm9hgdMKXYbiXxxS7oeJtk46cm/UBRDCCnGHz1p8DegiMDrQiQAoS
         nTxX/IeAEgc9XPCm1ywMCHsQKpOY6O/dwB04Gb/jyqq+eal3Y1uYnq5XbN2cXIbPIgT+
         n94HKv5YAXq71j5SR0kbSxenOlHqXINqfSS2sNRzRGUUvKQoJa7AJMYTzuEDHqlctRiF
         GYIAtY7/6sZ4Yhj75aoZSPb7VJ5q46LGJiYhmAjIXhmbVeSq9D855AlSe8pVXL4xk047
         TF/NXVrfqNfxt6eBvLzMbZewxciKEovHsjjEeWO08I9QFoSM4+eBaNAbB6ISK5RgMGYl
         nacw==
X-Forwarded-Encrypted: i=1; AL+hErEsBkHCAVeN/LUwVyyq1HdorUmnrOuOPWZjIUazyMdu1LlsDfSU0PNa4x9InRqrYr1L+vMxk44sH3k/@vger.kernel.org
X-Gm-Message-State: APuU4Z8ocbNDEVLWV3ayTxjVdZtqLTpA2Nvm0Ig+iR9pe+qiFCazSZid
	ziyrLWHbPfYi3WrR4Y7e4qGP6EEDDOuJ2R6h9g+errZp3rY+oRWvMFI+BYhV8yBPyFtnkV/utIe
	nPiuSonrlXp6oH1Rf8zLomPHpNPKGfnqidEkjfrsj1x38lk9d7DJ4ob0bYA+zX/k=
X-Gm-Gg: AZFdTZcHN6U1A6ZB9HiQplVZ29fg+4oHZkl+SVERI2falLXGtPiPM7/G5N32On2Zuh8
	8IwiVPF9g20FQsoKNPJt8e6N0dEHtJ53ZVP/sQ9EH5Qr2wPYhcIjZXx6/pCVS5uGbAZQdRriRfZ
	HVp3P2bAPUWDXbUgKOP3sdxqnUCbP9fqF21dMdQKUtXvJvOd5DYPg0uLQYmXsBjzZj0on7lI1Rr
	gcuoRUjVR5bwY5Uem+uFwZBe1SU6krJLiGv4NiiNN5bEhRnLWAsVYg9dy/FDp9D1o1GD1dALZ44
	66Iqo6V77yrV463Cksw6SzBBvnMb11LSyzBdPeK/20iixJH4WuZFLJGG1Eg2e5Couvx/Bdr6Pq0
	5FrFn9SRnMJd80O2O9umw7zCqTkBsym6mtsFpGpPWk7hwkI+S/IzOrTykvTnlO03ao4gF5v3C3y
	IJ8C5kgjGxSw0k8DnSeQ7HgqcYMM5Tz8ILBr7Hu3Iq
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22581955e9.10.1797324838562;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22581545e9.10.1797324838184;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm318036585e9.5.2026.12.15.00.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:53:57 -0800 (PST)
Message-ID: <e23e0354-2297-4cee-958d-cbdf751c05a1@redhat.com>
Date: Tue, 15 Dec 2026 09:53:56 +0100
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 20:27, Björn Töpel wrote:
> An XDP program that frees frags of a multi-buffer packet, with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
> packet or passes it without frags, makes mlx5 drain one page reference
> too many. This is a sibling of the bug that Dragos fixed for transmit,
> redirect and pass with frags left, in
> 
>    commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting for striding RQ")
>    commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")
> 
> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
> legacy RQ.
> 
> On the legacy RQ the warning comes from NAPI, once per packet. On a
> host with a serial console, a burst of them stalled RCU into a panic.
> 
> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
> program per case, on both RQ types.
Since both patches here address issues present since day 1, are entirely
sashiko driven, do not look critical, we are very late in the cycle, I'll
move this one to net-next.

/P

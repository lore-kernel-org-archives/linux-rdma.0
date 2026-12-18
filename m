Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=XoJA2A74y0TXqsWPY5TlEoEBbHXX+XLb27hVIQX/7m0sd/WgOK8Xe1FWwLRftGnuRMsc
	 tolb7mTYzEsZlJIXykohK+MKwfHVbJhXdG5J8sXWAz3uVTVddL029wtzRPtoF13xTkoH5
	 1zV7AHFN2W8sEx25E8y+EtW+iPOiSrvmI1aywG5yLG0ZRQyH8Wrq+axPIGTtt9/gMsuI9
	 9i4golTdr/g4sAGcA9vl8ZJTvWpFgMpI6QYjyoqsYdSONH6MNBsek0EF5AsUpqqnZWaK2
	 hf9uvBAHEg8bYu4ds04QxdaRZdlfGnj4q/dSD9Y9VmvnVlnsZF3zKDsmOp+TvFndP5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=gBhe0x/bDIjRhZPhQb95s89OorYvh6vcK9vjUrhdgck0ON9z+ziaksFgE34raAueNKYy
	 XJ0fTCm9ZzhV08TeaIzd3Y3AoAQlHzXSOybezNXwYFD1/tTLPSkqDEPThzzYgeIMN1YhK
	 3WoW+jc05qTTQmOZ+o65hjQpkcG1Z6GRwjBV0zrjOdGt1LckoHxn0GLsizwQlf47QHha5
	 E4po0jzEKeiDxhNG5cdCHJTKrWUumz3IdBUCRyime0ysmxoSP92IYNAJO2+q/LFlFIcR/
	 Xay3vjnJfDyoTfmdEq6I63F7Ni3HFrQISDxquULkUw2iT1luU6ZLNjxAnnBIstXA8Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D07606A695
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D07606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91c1f548f87so22516596d6.2
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=qt68OXfuPzKKguMSGzh1ctII7hIDXAUiSDQEzQDW/1pRyjSXT/jkhmu/Mu8SndvLPt
         L9kJA4qHid9Hrvwp8TSlIu7xvdR2/HoeGOQEfbQ7g2cf5drs01rNEQqG1sFel98AGwRE
         UD3fgU3u57i+27a0Be1KoVvF53b5CFZxZkFwOpwXiR9Uk6tZoEWBEPRl+2VnIQjNmiH0
         h2PkgVVQ+eSSOx7T/j1vUyaQtpF6xd96LrhKBaxHh3MPcrR3rs4GTp7HnA2OTEUKmrwz
         AYSJ6qrxJx6Wx5Ca7U4oP1/mlUE3nc8FzFFoEzMNVrmT0IRc9Zxbg+IpJfBMv0jffhaA
         9ypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=hYjRijQe8DFaaKeSSbNsHuF+4RKuWVL5vrstWWLNI24=;
        b=Kx4/Vr4xnJYrZ41sl6WGsStigQC9mYjs5isVRkRYstx1EI4KZnqGHKrtg1dtNw7+pk
         SwWDKXJF/k5wwmP1g3BLZwrhYvMGex+wt1LNLbXwdYNzHNGk0zHmvnuNCdY9Tg9dz7gW
         8vJHNqSKyrUZ7FHzaWr0OQXxSpeh/uvxc4A7OG4xeh5xOst5M6IMKBkbH5pmMdEZIvqp
         r5WwMubzb/OOVGnUbBE2MVF+K3WC/kIOq7NH7lk7lRAyiWyLo+Oke6557NCKMdP6mRI+
         MR8Wcwbn7r3lLInVYK8ICGq++niGeTDdkPPQqE1gDRVuDCISN5hlE29leqCvkJf8nK2L
         n8mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=VbXdFgm2/M5aXE5UDh41IZSbSEzdvUUQnyYalq73xDY8iCagtNHWVjskhUrG0dEjaf
         0YqW5x1X5wHq39c2JiUA8PyCHGog3p6/64FKuHwOh/MsRDIPWszppZH9jA4VHPOfQPHF
         P8XzICGMQAqhWiu2HiwSA9kFQg5YrJPwjpicZhkvg7HKpf5965X2D/FsEl91cst985P9
         hRs5GcyK6su/C6b1laXcaJ0Jnzkse/YUmVlamOAaMzLebCmtKwJU17n6viGJRHxjBLxH
         ATZa9TvRqK4E41y75C2p+H7t9xmjJu2OuWwrlvA7O0KD1KVjhQyiWw4eO87BS1+iuYsL
         HUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=XUwU/ALTQOfPINbwEbjvlATVSsVtuvYKpcFcOZjD60HAMgGvlDtPlBvx9FLtjjEEqL
         H4IUeyjC0+VQvNWA4Ox2cYaTjESzNsmftlU3Yky7j7UiC4E9aHnaiG+Vs6HLq/5iaHL2
         uU6M8XoMh2tMGfn+oGYXrz8juZwiEw1kGauIazH1olj2OiC3N0cMPF2T12r0Gbm2/2mg
         PZittM59KfjfXqzlY+CKdGWJU5xKIblyGdKNQ3WNbS1sXG0N09myVsF0kCG8HAqfbE6S
         VYdg4wte2Bl05ww94tlz5y9n4unzZjqo23YysOqLoJ/dekC6mz4MPOadfT0K8VCRtzMx
         n1qw==
X-Forwarded-Encrypted: i=1; AL+hErE/i4ZdMdS2aU/6F60vriFZt6eRm6CvCNEWlc7Yu4msihqYpvyrg8VT2Le1aRpL/hMzwWYi2OlJlzSQ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5QZBHoYzxHWhKNqvMar07WBmeOXCTYZg1uV76k3q+ncpxkcDt
	syMTH8OIBu2FyUS4S71j0HkGINhhggeWw20RG/+B5lTC8RiWJO/5EXkWi2n6Ccwjtnm6qJpMasg
	SYe/nq+uTiyDaGLLf1tLsIQzjA0St7Ug=
X-Gm-Gg: AZFdTZdZC+XhEBIjO36+O+eFv1p0fCZpqWTHX81E2555om/4VMnzaXBlyJ56HN61U53
	CWGOh0I3c/KRSM3UDJ7Wj7Y6O4YnnmWpZcTuLDzHAsPcgs6vmZ3n7Q5G2R6RVWAmQHzRkuCmo8V
	sFl/WHSQSzBdHevTIkb6HyU80nFYAEtD3STOegRFtP74bgwRiyW1Fe3Bd436Fn6tg1UcQBum1PJ
	CtzU5U4KfTyx5KpfvBwEMYAEsOFbVuI8o9oxL5xVqVmaYXVKENMESL6KFp/zqFU9N/vtS+hv9Hr
	pIyeN40z9D0Sp0FSXbiF9xtjotTnAXrXpZHAg0h5FYVDVhjLsvA8wDn7+sojao0Y9zd3uGMif6j
	epABn2FZtOnPfzOf4cr+Hi8sED8FSdLBpaxdXTAlYnUel1EkWSjiVgXRLzIA=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699920;
	b=2adfQvtCpmyrDpQ5xnblfq7EEOwHxGtDm0SKS2VTVssneXu1jLNByy6TD3lvC0RQKno8
	 ZyMsTv+ubU8XCpIXlNMOI78pGjQYcraZG7p9rk5MOVfksFYM3Y6ypJqpIMsHHCBvfozZf
	 69Lm0Fq+j0Rx7mFwGDdztmOjJ2zuwxl7ktI3OyQn+hkbegcrSxh0Kdh0vovOb/vCAU78p
	 QElW1kDRmHXzOPr/H0g9BhiGmOvfYM86rxfbGTbnKJdaenrpy+NgcARrMtYnVus4M7kob
	 PNserhQbMkD9k0mJFL6H8WvkCJX9Vw7IlMLVODrqDv/h7O2V/lptQaYLvIHzPRJsmbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
	b=CBpss2KFGlR1JQkNCu8+szmIJJjYN/sPyZfP1MQO87xhooeoGxXMWWbp+CUk30J0jW3G
	 NaQ51ae+LRISk4zY5x1w3Fh8yL8W+EFkOFH3Wi+fq6EFIAJlYUWHMkYEob0CYn1EUn61Y
	 Yyqjbw5LdGuDqQ18DHVAhvptdIWxtM8n5HcIYhSB5+TQhllGP2I+0WlbloJCZCW2X531l
	 dXwD3tdDBJJ6xmK5oZYK/d/jyPTgzX5yvTPHPbvCOjV6+hySnHzeBkNXlBMx6rfGS0qB2
	 FA6fJ7wAzmlu1pihFDN5XXEAKOQJBcaugibOz7ecjNtG791eoz5otie5Uso9nI1+YLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9ikA82o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F5C606A330
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 03:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F5C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9ikA82o
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-499f20c7054so1947383fac.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 19:18:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796699919; cv=none;
        d=google.com; s=arc-20260327;
        b=b/esJYanF6CBqQ1ACzj6yd0DdzNGriWX8cwtEWZdgKD/SrTIpDgWZrfFVHhSnZy3mx
         5EutiVn/yoGEIC8t8bpB66FqUR3JLBZjOrVBqukFp0DAMBOaTOnOTnxLF47MbZNU59X0
         65ORoaGqOOTpS3QJVGVSGyZMejeucNypGHwj4rUnCNSi0PMQpUevl6qP6/em5Ux/TCrx
         z87DdL4fejNVFN1Dm2ONV+ASbwsfFHdGgVveypqxjw1N/dEt3Lljaz/PRD2vaVJU1Za1
         wPrm8cR50fwFpnaGiFPcJa54BriskYBJQN+6svvHspjbWPKMz/RajQsfpGbFXshKj4mJ
         ucCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=W2yzkJBDrsy2AEyI5JzKvENIdjL7j6xNN2yAUbmnXpnTIWxEpDctoLSwKWNN7UW4VK
         zIsn7TVgtCRw4Vn5d70DMar0X3ajBTZmv4SqV06p8Sj4B14t8lcsJIzApEry2vPabS+D
         7/VgwXBxoI0RamAQwtakCQYC0nBfwwPQd2wYhBBXpzaqohfSdEexFFi83nX0CV0MBKyc
         lQWY5lqmS515d0TFX2TZbJEbdCBs27XzqdCx+Bzw8FilBBDNhP145M+jMG63zLgAl0Js
         NtjHpD2vNjoM2+/xcKxOQ51O2PfE5oZ2bxcSWmbCP+R7ZZDU79lJSDJKSTX+135UR1UQ
         YE9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796699919; x=1797304719; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        b=W9ikA82o7bOsVhCCBoMQ+Ko/Uk1DLjGgGnVQeItOXQiVI4iyAXADHUDJszL+WuCfGV
         tn4N8ukHC/TRuUN1OoWTniPiCk9uPDZbf9KJlz414CzQiqPHmMg62E2j6uLFJEM8ujJ6
         kPCrqZGJhQIpdo33mndCIrzdonc5poMx9BPU3cxUkALK7OSBvLAy7XaXZD9FKla9jeC4
         H9TLDdHgKvkTKWO+AyDgt22Ii3SMkQ5nVSk52GT9CpTl9H2sH5DMIc0bNad7Ckrb4uGN
         3fi9sc4KNY6Rxdv3DCF9OfPc00S084Rl1anD5XTNZQko1m9uodVtAsf3/agQu5chWQDh
         qwUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699919; x=1797304719;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        b=NWMSkUMpgInB8Yfmz+oyw5bUIcpogJr1xIToQUnvs+q/cL2aPeyd6+cBrFXHD18Mcm
         DY27rsjY4ugFEaiXPXRK71ApGZsqqihK9j4ntATaeMVIxYvjwV4dGWiJY60BhIxn+4wX
         +TZ7VtyZWYrhCzciHUY9qq270J4CIyuvj0kIfJFIfzIvfKJCRXPQA64OLY35VyNMIJyW
         FMliNUbReU5f3FO/tS2xu3SbBOit1qXgu+XhZW7nPVjvNznqP2cR7tdnIzGle+HmSpDy
         KJRfW9OZ0Sy6cpyGz+Q68Q6zRnjvW9byC6IjbOskh2rlb2PaXKV3JJaOfY+BzTQxvdTZ
         1lIw==
X-Gm-Message-State: APuU4Z99PK6M/vKWAAzyU/R67OfuSkQxxjoeBn+geFiIWKmWW/sixW0l
	dJt3/LmEAfcR2we3aOgnFsHc2RNa6JjhU2kUQc9d6lI4c77qR4PQZR9DuU6azE0Js9pjm+CB+Rq
	u3f8paqsjNlqZfr6qr2/NzWM75QWWx/DJ+dF9hkn/
X-Gm-Gg: AZFdTZcmU8WmwMpsDbDg6GK+NTWlzCchQblQXAUMbqjwQ2faTEm1hFR6uURKbK938Nt
	yCY+/2t46nVS2ruC4pYEoVPtoUpfWfEOp9DtJJUXtfzMuCMWA5g6E01oQW7yxs/z0fxOPhjXlYh
	i+FJ5TepIMu0Xt9NoZNS/OOz33v7f8D8IZUotaQlUu7VYlnt3L03Fa2c3334bMjBlZjqeVPe2gG
	OguP1FE9tPdF3goJXnng+QrzS1cI9ch5fN2v0Hr+3GWgEPg+eKMK1ITvJJinMHi+bq8GBECNfiG
	SkTXBhQWkfJe5//8DbwhxBL8TnnQo6t7zPzvChkFKk88JwVsPauWaLgtQGg0KNNUrwZq087oSc4
	AxraLqWPNkGvgFxgXH3mCTJvuU/+71ueyar0pvMp2p1/9SyS6iSxxiCU+9jC2bCLlbYYTIEWVCY
	Fir55vMlCRpaEkcPCLNdvMq+5R+yk=
X-Received: by 2002:a05:6871:6989:b0:4bd:2ba9:81cb with SMTP id
 586e51a60fabf-4e3d11203c9mr10588878fac.6.1796699918829; Mon, 07 Dec 2026
 19:18:38 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208015538.1050656-1-jmoroni@google.com> <sashiko-outbox-255619@kernel.org>
In-Reply-To: <sashiko-outbox-255619@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 22:18:27 -0500
X-Gm-Features: Aa3M54os1S7BsrRlbWgaRjuVvsL2lUnJbTbpps3PbRhd9k7x___BH1DoGiDCfnI
Message-ID: <CAHYDg1Tet=6Kn1sjyN4a1+kNxHN=WyU9Xt3C5OEMuiCciCtR9Q@mail.gmail.com>
Subject: Re: [PATCH rdma-next 1/2] RDMA/irdma: Do not flush WQEs when a RoCE
 QP is moved to SQD
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can leaving iwqp->hw_iwarp_state stale at IRDMA_QP_STATE_SQD stall kernel
> RoCE sends after an RTS -> SQD -> RTS transition?
>
> When a RoCE QP moves to IB_QPS_SQD, irdma_process_aeq() handles
> IRDMA_AE_QP_SUSPEND_COMPLETE and unconditionally sets iwqp->hw_iwarp_state
> to info->iwarp_state (IRDMA_QP_STATE_SQD).

I don't think this happens in practice. I just checked with my E830 and the
suspend complete AE does not report SQD as the QP state. Moving a QP
from RTS to SQD gives:

      AEQ: ae_id = 0x900 bool qp=1 qp_id = 5 tcp_state=0 iwarp_state=2 ae_src=5

iwarp_state is 2 (IRDMA_QP_STATE_RTS), so hw_iwarp_state stays at
RTS across the SQD transition and the check in irdma_post_send() still
passes after the QP is moved back to RTS.

Also, before this patch, the SQD transition set flush_issued, which is
never cleared, so a kernel QP that returned to RTS has its subsequent
sends flushed. This patch doesn't make that path worse.

Thanks,
Jake

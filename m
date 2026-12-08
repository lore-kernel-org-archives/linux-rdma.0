Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796772820;
	b=sl12fDFf1RcbN2zzrdyrua1JuzH94YCDp5CjV6Sn9oe8jNj1Fd97pPUEz7VKxy4+aYTA
	 +GdBj9ljsvu7F2Xhc0WqirMAWBzVeIQ0AXStzxu2ZXYB5Ma82xwgL5ImiuEn9UI6uoqL7
	 FHIi4B+aaejuxMBOMKs6WIDUORKe0C88MfpdOpbZ78pbBvqtOHv1xnhrTecPhE+8woIlQ
	 moQS1cH8aFrtLTId5fzjIr9cz6puHjhQ12N647kE0WSjXan7j3EDU7rL/Y0NuQbmDjnb1
	 NkNfIziRUbjMq5YNYn0B73V8OLNI0593PYTHetgx7b4G4WsQfjaz4wdNftxKASGZgHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
	b=jbZxzJi7YDaQmXGXTx6YFyl/etp4phyNtgpC1DP8asDlRBTws9bDDMSyVaQYyfOesUdM
	 I/tmwF/9P/kyVwmAaFdyqHGVzNvnnQ4s7k9qtee3CYfz+7+VYHTgWn0hIWGfH/L5XUbzC
	 vAXLXQevVaJBfrn9q9caiWJpw78F8HFeSVP9PrXxYfgqAoKAgVf79fX08Yd1la3PBTk5i
	 hTTzdseYgmaEJBYaA6rlGWhrIoH/hHXJp0ZwFcFbkL0b8/rf7iAsoF5Eaa+3LvE11EV63
	 BdySy0dtKDeQ5nk/SrlALHYDiX9yCmNN4/nXVdqlULSxwXZW0nw0kuueVc/l/i64O9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EsatcCF2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DCB606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 23:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EsatcCF2
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4d113bb814eso343853fac.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 15:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796772819; cv=none;
        d=google.com; s=arc-20260327;
        b=eSiYNryvOQ+wZ09iSVbq53HiSxeVWYp5gcvMHdLmlpoJPxqSSfI2axo4IeTGKn4oQM
         5kE1uq76lfdQ0xpZt8R9PDua6HFtigHtiOlHkrrsFtYCDqR2WTnQOfwOEsZahjrI7Daw
         JlQrxAE+vcNYwInEDmtkBgHllWM51EyJ+3vTyyL9TBUGPhBcT4SkNnyF0g7M5axAOTJ6
         AYTGmBleKQqXIFzbdqhwVSzoAGVQVmSlAChtyH9cX3wc7/hIrxdTl3+eXL3sevGVnK6l
         ZclNLPQJoMQ/hUP4TRj0Q9qf+vJ0OycW0x4M249p+6NADINHA/7SrjKwBPrZFsr2AbFH
         aI3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        fh=mU/BYiNptujA/27ja3e5J3fs/Ojf1mTGhQixJilK2WU=;
        b=m7z4EvUnfCEGYzL2CcRegHWBLq5C3UT81IomdNUATur8Eq3yq9g5GSjvgvcMUTcQhX
         uAwIGyzzyzuoPLcovUTQiO/FEoL+tlZDDqcCUGnxa+xPqVWG2q1etUku+L86CWMrQujZ
         LrLhJyR9PwNgMw9C2cr/e49B1N3glemiRIbmovGkl4BlqtSCwDbsHtBuI4W0YAxtywQI
         CALKA2jN2O5R26w0EOtr7AVckLchYWAndx2luiDy3KDwfg5GrE5c00I12uaahRpv8syE
         UB3TC8OuEuN3YKZ4QPYux8FoThtCKq+lB8TncCr/X9DZtgVFOKnqpfBGE1Xc+bcBg7t2
         tXvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772819; x=1797377619; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        b=EsatcCF2kIVwKXQmLMM8xbsn+vpoHR4mpZ8adVye0L9Ca6xbLkGgNTfFATockozKAA
         raK2l/gY4SJIIPCkk1Od//1W40XRSEUIlz4ILcNLmnxBlqHiZ/PEyxHvVK3QlIodgXdv
         SdD0/jiHDMXwWxDeh6d4XFJzIlJnKy/0F8AaVYRRtOSTW+W7Tb4amXW4DBhx9po/LEdQ
         /NFWQb5Vx5/EzkxGfgmpVSCPxtLoqSGC1rTs+yLIZf0Iattkbfgxyo5F9hWGGr235gs6
         MPvBKcmk02z9gsYWHvL5MeaMgmAA2gNI3CIDYjudhrlJAb8ToNSs9sX/cjWa4O7mdU89
         QgCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772819; x=1797377619;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        b=A4nThEQvn9sOaQsh+USVXr5r0zXz/yoIHuA55KfzrV7NdOgfdT68g9k7EIaJunkAEQ
         /zubmUuPNePWwxhU1ztERVtbFiiS1F5NYjJ0c2KD8Xy5XRs2fhwE/HXx0dNzQxG8kusX
         VSv0DI4KwnQaac7TlmjiVpTwwwJEAZ7SPSewmRt62NSa1zgGigoAW3YQ1LUP9DzT2EdS
         +KdTVPPUS9YRtjOextuN5rVZ2AtpSTR+xI4IvysMqps73UVAEKu5wbm/rWf/6Xt27nWV
         Gz++ZUoqI/Il6LOVXA6JVP6fx3kLaKC3EjvLxHt0pCdqjx3fDI0W70wqcb603Q1X2y8A
         GpgA==
X-Gm-Message-State: AB4q+uGYNUcBSIlqPvfWSgx/vUiILqZTZd8psYUz5IByFO9EfAOc2uMc
	LFM4gem9pMMA/6bRRlbuAkJq3SulizzwGS58mxEyqrv9kXbUlBlpmwVIRwwzopSRgJ+k4gT+9XM
	nKT/LZjIplilorAc0QDRtEjev+mxW/P6I4LMk9VvV
X-Gm-Gg: AZFdTZfwClrg1klGt7ItuUJIxTuKZ1UnJc0J4vqedTUkbQrfK/iJBlFHH+0v7nCgazB
	q2/9kgPL9EcxCtvnhcjbhywYD+Ul/n7ol8zyJWF/ebYT77rhYc0rB997gQxCizV/EOwxBW7VVMK
	ixxttdMssTZ94rx+ZcTTVpzQtcWxJaVbGPJ2kpdmIBmv+KpCtQyGj0Mo/0V+8SebfrSN1VViPmK
	y2Imbn63kRrH85D53OHTsc0RwAL8YboanvJ20lsqwXCFY6Grwm+Yl/19/DGkpWcl/ylhrFx6vy+
	Zj/iyS/P3qfCahMAH7rypPV9kJJNbbXmzazHT/O414A2qpyCTEMrUAeIg/bevNoI0ID0MwA/8+O
	UF+R7Ta6aaQm1mHcd/p7PfcLZPtFzmGg3IY+GxBFsXUbAni6SpVvkOyGvI4hAO6NsOH60ddz120
	aVKuLVkVVaZ39OEn/T4UXbadxSbqXu
X-Received: by 2002:a05:6870:9a1f:b0:4ca:4564:35f with SMTP id
 586e51a60fabf-4f1eccb144fmr3007913fac.40.1796772818774; Tue, 08 Dec 2026
 15:33:38 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208015538.1050656-1-jmoroni@google.com> <20261208015538.1050656-2-jmoroni@google.com>
 <sashiko-outbox-255599@kernel.org>
In-Reply-To: <sashiko-outbox-255599@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 8 Dec 2026 18:33:27 -0500
X-Gm-Features: Aa3M54oKN9bTMIqAK1YatdGnxnuRJOsNpB585LBcow-SK1KB89Sw3oDrMLqEdKg
Message-ID: <CAHYDg1RWEUaEMByb+hLOWX-3gytN4N=1mfJXEqMHMQfeYMOu4A@mail.gmail.com>
Subject: Re: [PATCH rdma-next 2/2] RDMA/irdma: Generate IB_EVENT_QP_LAST_WQE_REACHED
 on error transition
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, Kang Pu <kpu@google.com>
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can concurrent writes to sibling bitfields in struct irdma_qp_uk clobber
> destroy_pending back to false during irdma_flush_wqes()?

True, but the shared bitfield and the unlocked write of destroy_pending
predate this patch. irdma_cm_disconn_true() already delivers the QP
error event after irdma_modify_qp_roce() without rechecking
destroy_pending.

I can move destroy_pending out of the bitfield in a follow up if
that's okay?

> [Severity: Medium]
> Does emitting IB_EVENT_QP_LAST_WQE_REACHED inside irdma_modify_qp_roce()
> invert event ordering on AEQ-triggered QP errors?

The order is as described, and for IB_EVENT_QP_FATAL it has to be
in this order based on my interpretation of the spec which says that
the last WQE reached AE shall not be generated on a QP after a
catastrophic error AE has been surfaced on it.

> [Severity: Medium]
> Should IB_EVENT_QP_LAST_WQE_REACHED be suppressed when the hardware WQE
> flush fails to submit or complete?

The QP is already in error at this point. Suppressing the event would
only bring back the 60 second timeout in __ib_drain_srq() that this
patch fixes.

Thanks,
Jake

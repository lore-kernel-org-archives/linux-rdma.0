Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010006;
	b=DwKbtJ+LHeP4XpzsYWrd7zwKRljN57u+YeKaI7/4Sd0sXGQjTpcc5dmdE+CUkmoNbfFM
	 0l9oKHHOWuxOt+TM4MiT61Uf8OG/R/V5/bqpN4naz2EQ8ARhd+zMk0rHxit0sHxehfjjG
	 LZ1YsAeJRcWokvWoxEu9rVx9RP8jo5+Mx0i6k0h7TaEprmge0YLbDOMfcJ47G+L7PDLBR
	 3Og52SnERDRgoH43EMHGdwfIaEdKfODXnORslPu60cn6Ru3KKIdXuyCsc+YXD1YLy0whE
	 Cs/Anh3DKnrWmGgbXAJ/a9WzDOl+5KmS+mihN4Hzwfn+B6M/tj/aO8Azu15lEs5EaBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
	b=q7BO3OsJCso4HEyqK3PHSl7jgovzVmbJQwvtBuu+cnf4CTnQmy5HK/Xjh0mJbmCSGCAg
	 Pi4+Nqbdi6K+iDSOJAlM2xpVC6uYAFF/w5luTv+7+gAyvlXAquwMKYNu6rZfYnyqYkD9W
	 Rt/8qUtCKdo9jaDSStl+fZRumP7bb2/hYSiQqF9S4OlDcrfNNb738wAyiCfMa4MscqT8Z
	 wrph4hrlIyBRUlD1FLlh6yZC3pjsqCwlWWRD1etlXQjOae5Ge0+Is/0VxFFNbGnJICdgF
	 GnFIpgqeyKKCmqQF/7J5NGdp47vZ3wFPEaRjuenqhthgXEnlOlC4MYI3FLPzL3UO+kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZf9VDpl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72467606A325
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72467606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZf9VDpl
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8643e92736eso632490a34.1
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:26:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797010005; cv=none;
        d=google.com; s=arc-20260327;
        b=pnXKNZU8e8cwojxJmyyiXEbnvVks9yvJj1Au4QyS+iCJPQl+zzFW5rVzugb6YhGC05
         rpnpVNw/9uE1eXoMvoeOUY9tc/56Ej/a2AF4phGoAcHzbBs+Zdsf/1JwAkOd2TNRn2rN
         N9EMlDSS6YN7XTmAoR1H5pHrFvBziRPmmbbRyEk9bFQ+Ax9XCU08xCHBcxNtXlGDyjWT
         Fu+k5uavXxhzG8p/tUODzkH9sJ0uk1fMno8ucGLJjQq3P7fU8lwqvnnT9LNRVcn0aOFh
         lQELKrwSjgOL2wkCLqP3oM5GtwzBQON/F+xKWfObYarf9Y3LebkP8DdYU+0PHN++Pys0
         CZ+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        fh=39HWnx3RZ6rdju14nPN22YekOSY5+qW8hcZqoVNvQvk=;
        b=nSL3hw78wmrMJC1faYnMF74HBoiFdetI2ucEfZ6aJrFD3YyE1PU0c6zZnScawrI4VA
         WwKnzLNoKAc8zMiUTUt861EvOTEc90THSiFHucvWaHzXCehxrwkpBh/VGzvWvZmVSUWZ
         X5Di+F+/ONEgP83CCLFNIBee/J9hkMd5xMQKXtIOhhdlwcznOBlOwVdDNmfhbP2xcrqG
         FCA/qrnnYtUbdkugyiVK6uFGzdHTCFMaT4QK9c5jCn3+fgLclEKPqjsE2Y5lwqTJIckt
         EagSJfuk56ZnA3KwH5Wt5OgCfnHSC4HBmGuu8DDC41qiyyvbrBYItyUsUvQvf8MB1vx8
         iOsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797010005; x=1797614805; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        b=LZf9VDpl8jdK3sAkyjZTKEw6DJFlLTPrFUUdHMGLq5KyaWmGhV4LLcZKzoyJkvQ87L
         Sn9U3d2QJ5CVFm2x2rt0cspHwoUFELrzo+eKPoI1348KbhmDwfssqpo3RJdz/ggcgOro
         8t3SFxALvWb725a5qVgtB9u4aBK879IiCxHPIYzPWxzVvlSsx/Fvwt8ck6vSKZ07EDol
         UHU2SB4bpzCXI9hU0HnafP1fL4SKyeWNNk63lS/y9jY5lznfWOC5CTI6kwnjqiWSoyvq
         ngJzgFuL5/ODgaJcJb9yKhk7tyCd1+zLwnbCfMohTwqz8KMSElLv8iX4UvyQhJtVFTuz
         fDMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010005; x=1797614805;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        b=cKBV1T9TQHqAzzhJ9wQlKzHnokYL2K/jkVo3Yq1S/RQ8sU3+LCHT3fa8QbJwjarN7n
         WkW19RbPnHzVL9BCvqmeT6s0/xNLnaYR3DUx0NuTjfRNQV/trOO2aTvLCAPATd7M54N4
         sskVWPKUsv6VXf//agh37RbQYDN+U447K8/EvH2s9sIeHjlXF0/gvBdvIggDak4q0OqH
         UpdqMtI4+o0JNOzFjVLVLiqDo2bxmolp+iCvG8ad0shv0u/LsXBFkb7EaSEkRj7gCtUC
         GX4qb9Vq3v77loqJ9vAOJ7hnvlXyppAUzH9R+EguObQzJb0eIhzSlft7iVfGPh8c72q5
         Dlsg==
X-Forwarded-Encrypted: i=1; AL+hErG/W5cWVuh53PiY0ow8218glPM73piRl09NL4wNeib4UEv1NUk6Zm1Vgf0MYqO+rFNs5dWpicq7gMR4@vger.kernel.org
X-Gm-Message-State: APuU4Z/IRg47EjW0iQ7gfE1U7aFtv4EWYb3qHGPgY+010qf3DuahnIZt
	Qvfw88GRdaMCHaToeY5qpN0KkHI84dOmObcOgH2ACKrbxP7RbJZoSXMzOGUC/O0zeE8L7ZST/ri
	fKf+vvcv0CLHVkqiG3V9+IxGd4X5XKsJpGpfLOJ89DhKzWENRSCUH3BaHXqI=
X-Gm-Gg: AZFdTZc7Jiqku4DI0kX5WpLQJSHHTKT/GDkSggJ94fAfMfYNT92ewzBsvCk/bRMPAHl
	7d7ZSzYs3rW6MkWiAFJADCK3LRl1r7JYuEIrLKZfvhhJADl4zPHE5MEmLftDDsUduT3geVclFD3
	KI5bAYFgHx6WZdkS5Yn3XckdJcVhCjMeNEFmeGbExBTnAXUQnh2a9y2WL2XDuBDRTM+vMS9OT17
	wEaX49D5j8MUbrEWl5Q+jEDFSW0DmEgZ+JwgCsKYs9DocDtsUhDiA2mc0jNOAAKrL4Buji/FfUD
	dZCr1H/BZbIjB7hZ+BnW6K8wevTM2v3A0LMGwvu4GXx4jExWMN62DKayw/jehOxTLsGMXvQSyIa
	IEKqBKykocARFrV1bsJ8LS5mGdRoZzZDP8kpP2v3vrp0R3YOrqyl3GirxxjMr2WcdYEoRep3Zk0
	fEZFIEQgaTICkE2O9vCPBRFG2k/6u5intHClejCYx7DvUQRP9keXJp+Zn5
X-Received: by 2002:a05:6808:c137:b0:572:878:fccf with SMTP id
 5614622812f47-57fc6307308mr3405401b6e.59.1797010004834; Fri, 11 Dec 2026
 09:26:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-2-jmoroni@google.com>
 <sashiko-outbox-260020@kernel.org>
In-Reply-To: <sashiko-outbox-260020@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 12:26:32 -0500
X-Gm-Features: Aa3M54rz28z6x5YsiNJIqR5jQHPOStmCUrd4QK4rp2ySLfl5glhXAoaXy-s-skU
Message-ID: <CAHYDg1Rs6ymNciD4T7-J+EUngj7y5jd+29M6SdCcrZzBHJTgOg@mail.gmail.com>
Subject: Re: [PATCH iwl-net 1/3] idpf: reset the device before removing the
 RDMA aux devices
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under device_lock() in
> idpf_idc_issue_reset_event() prevent ig3rdma_core_remove() from waiting for
> the hardware reset to complete, leading to DMA-after-free on a concurrent
> driver unbind?

This is a pre-existing issue and is not worsened by this series. In
order for this
to occur, irdma must be manually unbound or unloaded while the device is
in use with active RDMA objects and in the middle of a function reset and
specifically in the window between idpf starting the reset and the HW stopping.

Prior to this series, this condition would occur for _every_ driver
initiated reset
which is much more likely to occur during RDMA activity.

That said, we can improve it a bit in v2: I will remove the complete_all() in
ig3rdma_core_remove() so that this specific scenario at least goes from being
a DMA-after-free to a stall bounded by the timeout.

> Signaling reset completion without taking device_lock(&cdev_info->adev->dev)
> would let ig3rdma_core_remove() wait for the hardware reset before freeing
> DMA memory.

The event handler has to be called under this lock. It is what keeps irdma bound
to the device and its handler/private data valid for the duration of the call.

Thanks,
Jake

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288910;
	b=zPE5sd1LIlbXSw8AiBxXyw4xCNJlo/LbLjATvX1q5fv73fvmxJfF00QslT8YxvILmi+i
	 5MvoxBmnxgGBD4edUacznrFK8yHLPy7slWTU4cLTmN+XFvTuMnxvojcr/Z3bjdAYegw5i
	 qAVlcJI61UqAHjFkJ25qBZ2motBWIBc/jYmVJ78C+ANFDeWmdJdLWB8pr8SVni3gmbl/y
	 IeamECPRZquspGXKV3kc9vjWKzaCgiLhXpvIVReysWJseDnsDIhmc8cmfYmZ4EqvzC2un
	 p88fC0FgH3sglbA58LSZbjX70/iOB0WVxLVE+KZ8C02KIV26o7QFeQFuztB5w/Ikqeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
	b=MrgK9dumN47jqIko1CQ8pDvvr+hQ1IlWLCxGYeWEzv+SE66tv+RDU9ARXUL756xI2bCR
	 LoTvNDOtWRy8sluDNdpcu4jsjeFX5l8PV8EyOKapqzk+fujJ3hJl3RXFilXhRXpT1ROG+
	 nQu+NTKdaPejdI32cou2xtzPWg+NjoLEhVPvDZHt5BDzgWupPTRv5TS6BM4dxtf3JC4Ii
	 hGPXreSPWiwIX1FAMNzIUwgbWRGWN0D8EVRx/t57HJyCUAJSQTrqkwUx8iztqHTW3fBQk
	 CFVQbxFgPzGtMeMxgkPrN2mSAT31aQIn/BVJqTRRT55ug01RuX2dGoKXlmkAv/drIUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aIV9we36;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C72606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 22:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aIV9we36
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-46556b9e02cso23496fac.1
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 14:55:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288909; cv=none;
        d=google.com; s=arc-20260327;
        b=smz7pNYvfjgw1wGRgHIlKczAJFZC2JxkG+qtLTcOFkyuzQwvq8qXx5riHzAsSNh+bL
         UwLmt9tfCQBuwXvLIWgnRQNupZ7bGRhTCOIoKZu6y5Q72SXZfdl2ZjyZFvKpSfWM4tif
         RpcH4/gWZuJpi/J2HsLfI8E8/CiWall+GOIgb+5ouRABJMUD4gw+qHDKSyAktEmhR02F
         Yi8zePGxCGeTbQAZQZ7QPWRwb7DAkJV3HNLdEXuWUbQXvyXRGMQQAM7HAimJgov7zhSl
         bYH9Ut6+sc5rLNbuFPt08un1Ll7YXJPWw8m1uOE2K3EP+bn7ac9Q+Rg2JHTXXiOaze3N
         oNfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        fh=5Asao2dWiErikOK3Oqegmjl5/vy9z6fWVusTDAE46UI=;
        b=CzJE/jnXI85zGNeV3rDY5PU6ngEbPYTDVRh5eLQj9bQfh7Is3kk7AMWM7CZDS3fvt6
         b1WYAgNCKt8dseEPQwtnJl+Qrzoh/Mz5YIPo9H0a4Or+rpDTegvubNhdyePFrU0uijFF
         jLDxH5UP7KRkxCyl/FTUYSc3Wi+GtsNOEezJHUJXKJ8FdxugC5psMdYj6RwoU9ep33O4
         qrJIOFn3WyDEPsbEXLps9TnjYY552Fztz/0yejvbNtCjNDv/eA1ZdGK+u0niF5Q6YULg
         Rx6iUslReCTZpX/OaqN325QGtMJ/S5lrsCH9l5Fy8SJkSdMb1qeurkbt2YZp2Hg3D9mj
         9SfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288909; x=1797893709; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        b=aIV9we36biibWl0dLybnfAyv/eQjlVoAjD/M5Mk/Dcsyfcq4Z0S9xqCKIdoDIfO7RR
         m6zGlTj9HNvvCbBU6UCA/0/ZGn4SoRJxVkHtYE2R7YTn8QaO8mm9QTG20TETjbHq0SYL
         qaP7V5QjVk7+ndqxlO1jGq9Ze+EDbvzkm8TlIzlB1cpCkycsmODxplOSdRZmFXJ5YHgb
         Whw45RXerI4hPInLZ55pmDYUQutMzY1CxoRi9tOdgCBfNiPCYwrrhc4GLCyBlgyuOvAs
         7k3l0MqKMeZWsiS/pyE4sVv2D9B9PeuJu6bIR5PDuDrAvYj7m0boFcE1uFwgsxXF/mtn
         H7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288909; x=1797893709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        b=06MDoL4lDRY4bS7IFneQ73l6UUFvwvCSExde9C1hYA9Y9nGUuwtBiJl6ZRsCRLzMtz
         bXr9l3PfmnZezlbLqckXexP4snLvLG+CqN09BkHWTwRT/BiZKmM4LT8+0WvWIwPH9Obm
         +P1nws6zk13KVbXJ/dpv2aw42pI0b4L/A+McycWBof5CzoJf7N8E5sMhsCugr4VS26+j
         zKyKj5JoOPiD6gvzl5f7MBk3C9NUt/eD+gqI4VCKJaTiV/S0qBGZOD7p1w+jdxQByMVj
         ldHlbaqOmR3r2i81RNPt8n2TfhJ6zkT6q1D+wMs1QGQf/XmtSxTI6nrrMgU07Bmsr+jA
         BR2g==
X-Forwarded-Encrypted: i=1; AL+hErHHqd76OF8Yq5SXmHGUx6IvcQlidnh5AcPePwCfKZ+wPYT6MNeh+tspJLamXBK1BnK7M7ZwPL+04RON@vger.kernel.org
X-Gm-Message-State: APuU4Z8D3hjSPiOVESh/a1osT1xwHYv0kt2kAhVHIcjmiHsQeWa6Qe6s
	iUxCsp9CI+5yCyzdhMAik9EldIKz4z/vhbaiSOnKxS/VXfkLRZE8xcbHkgZyKKuIF2kSeKVR6zy
	tmNWgxgsvXH7iz3hhvVlnYoEyioUduSexF7ylvWnO
X-Gm-Gg: AZFdTZdzqLAPqj9hN/H9n9rQcF82pOyyto4rGRWlqFrzXjLX5t/r5LXyLmuGZ6zG5rd
	ocBCOLRciPrb/rm2XJII23+3WEm4O8fPwdFDNZNUoImhWjjd9Z9GdeFFHnDZzgWrShh/ACdkx+q
	3L+VyBjujmmbgPZo9aslvR+OiXH6hhcvjTKWE5irfIbi0aHiwyLKnykuPMFis4vhd5OzW8EX8a/
	FzKZGltKd2z0Tua8UNWHT+gvFhiME+27R5U8OS7mJTQ9R1Y6NLZHsN2VZ5DssO2RNKc/GeMncQb
	zlo/jl+k7SZ9j9A2HqOmEQEzr3U0wkj2CrWmwJNrKtCCifl2GCPkkRXxg2O3AeTSTaJ2d1Ty3If
	NaAeOIdh/HCIPDe4A7RL5BdIlPuhu2+3MRAzYaVpYOX64kY/2MVcLNZwrwjMwKWu1uDx+8LRgph
	G/DiySVd9woR4dHPoWm9ZdU45RMS8=
X-Received: by 2002:a05:6870:d8ce:b0:4f3:4d1f:367b with SMTP id
 586e51a60fabf-506568b00b1mr335993fac.17.1797288908769; Mon, 14 Dec 2026
 14:55:08 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com> <20261212022755.747945-2-jmoroni@google.com>
 <sashiko-outbox-266218@kernel.org>
In-Reply-To: <sashiko-outbox-266218@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:54:57 -0500
X-Gm-Features: Aa3M54q3Ya6NPvuNylvKVq-S2pYmuqJs8nngMtOimAeSB0NSIHUB2wrJmKNhzI0
Message-ID: <CAHYDg1QdTjMwayCb04jxvdorBte791epDNVE=SNKVCWvhqS-1Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 1/3] idpf: reset the device before removing the
 RDMA aux devices
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Does deferring idpf_vc_core_deinit() leave the PTP clock registered and
> idpf_ptp_do_aux_work() running throughout the reset and indefinitely if
> idpf_check_reset_complete() times out?

Ack. I will call idpf_ptp_release() before triggering the reset in v3
(where it previously ran inside idpf_vc_core_deinit()). It clears
adapter->ptp so the subsequent call in idpf_vc_core_deinit() is a no-op.

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under
> device_lock(&cdev_info->adev->dev) in idpf_idc_issue_reset_event() cause a
> 30-second stall when irdma is unbound or unloaded during a reset?

This is intentional. To hit this, irdma has to be manually unloaded or
unbound during the reset window after WARN_RESET. In that case, we'd
rather let the destroy wait out the timeout instead of waking early and
risking DMA-after-free. I'll note this in the v3 commit msg.

We want to keep using the IIDC_RDMA_EVENT_* mechanism rather than adding
a completion to cdev_info just for this case. The event interface is
already shared with ice (which reuses cdev_info across resets and will
be fixed the same way), keeps the fix simple, and requires device_lock()
to keep adev->dev.driver valid.

The other two concurrent unbind cases (no vport bound, unbind before
WARN_RESET) are pre-existing and not made worse by this series.

> [Severity: Low]
> Can a concurrent irdma bind miss this one-shot IIDC_RDMA_EVENT_WARN_REMOVE
> event and stall idpf_remove() for 30 seconds?

This requires modprobe/sysfs bind of irdma to land in the narrow window
between WARN_REMOVE and idpf_deinit_task() during idpf_remove() _and_ a
CQP destroy command to fail during immediate teardown. Even then, missing
the event only adds a bounded 30s wait... the destroy then fails the same
way it would have without the wait. I don't feel this justifies adding
persistent removal state to cdev_info for an iwl-net fix.

Thanks,
Jake

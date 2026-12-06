Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570241;
	b=xku122ebwMgwyfVcOQrVJM7HtNHwggY6KbjcGormzaX9GuJv13ksYtB38N69TpnAz4Bc
	 fRUNyYeUVJoxMOk0mTfGic+15JypUk6zuaYAomOcjqseUDRfF25u52YSfs2wDIhTt1emh
	 Gv0mv40qLGfom1SQFGsAHDblbr1f8hnjN/BwP/kRDfjMwbqbSq5sAmasmUEqbWyosHQu/
	 f234g0mqOldhyH+H7nmotfsQayqwbYHSFt2fTEJM9mo5Y3uVM2L60q7KCwtWB4dLGc3YR
	 FjGvVQaQ3t5uNisBgK8hinMgcIirVXLFq3EMjFyuUnvJzymGEUNOzcBllsrrnX8m/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
	b=JkLJ+lIpQDYBonBjHNefJjDzhBJssz9phU412sxoNdya68BNsnkLY9YjRVhINOMmfMa4
	 F/9T2GZm+eY/lW29ShIqmLz3zHvkCSPk2DY4g14EAwbmYl6k288T9mVK54mqcaI4KoQTA
	 T/hAYkM3HD0w2udvucoRy+B8fgc3cIdWe6TLisJvj2yfWZ/r6vi6i0WqFykA+o6vac9/J
	 7619JMZiR1For4XDd6vcOV8fVorF4jX46RHcV2pE9oHMKMkG3a0NMADHiGi0UsDZ2l5La
	 nlx4mE89GdDXColDFjfUzOfukwZ36Xxo3IQpaGfASi5Imbl8LFkkdxJm0hG8W/5mvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXJgHvP8;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87873606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87873606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXJgHvP8
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so19740365ad.2
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 07:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570241; x=1797175041; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
        b=GXJgHvP8LBbwrBWMHKi+LVlf80UfJdB1QbDnuDxto17vfNrtTJyLOp+BKHPRi8rD/A
         OtTX8X3Rt3a3N4IgPFqUCQOllh2JHVPnlF3ikN+5bKXkKmATskEp6plH0DMNqOqQBadO
         3EhTrFdHCdsPxyCtsQbopfA3RpV8l4WL92Bx3AHitWcjUNK0J6yxealm4CTbUlIv6G0A
         ibIyDRShUqf2uaVA+0PJqt4vDNPyw3PJfW1QdBBcahlSmFkgnMi4y25C+WlOSFhBe5dg
         YpEqRwR6GO2t5DJqToLtrmYeDXP+OEuJ4SSeM6GaM+hUqQbvMtrejDxjKqicG6ygRiRQ
         0cpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570241; x=1797175041;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
        b=zA4T1Ma7s1l22GcBXFPuIeQ7kJH9Y/TrLYgtFWvOhY3zRz5aio+mxh2Lx0aElU1Msc
         qA8lkjHasIrRernCNwfWmLUidR2TWJFwhfTPBGYxvGE7rRqnUNxOYps4abZ9pIkTzyx1
         Q7kL9EIKpddJkEdSUC5EN6w/bDIdJ0cFTEFdCRyLKFQgCwXeU9cDtm30SsNr6AHEDRY5
         OlcFU7qv7lYUJkQUgOJWDb2PB/3393ibFw3lU1C3UH3Cf3McKaAQNyX+WPnuWCuQkwyY
         s05nwzZlHtOU2plDI/UY7sIwPYGIu0U17kmlvhGXEp17Ohg9De/oLBFSgTBwwQtxaQIV
         HTwA==
X-Forwarded-Encrypted: i=1; AL+hErE/ccyCC7ynFyMrwNdrGPJgmUnbX1lNr4mxfDbtdNI9VVbmHCcDb6ADtJ8csxHshgtu9toeGXh4Ij8x@vger.kernel.org
X-Gm-Message-State: AB4q+uGWFp3cZ9GM+WeZ4rX6+GUD/Zx0llD/0G6UoX3WOdMTox0lpVnf
	bHh85nd4hvXOxi7F+8pYXBxz4Q7hI9FNE2Kp1RUN8SdQ+xjeT7B55lHs
X-Gm-Gg: AZFdTZeecuP8pIkLVeJxgAlQjleIsxn3CnaePOlVf9t64/k5zN9m1LZQ9YFmKlVqvRp
	hBwPdI/ghkZ/p1OESgEFs2UoXc811sJGGzGmRHAa/6zA4QrOA77CFz7hAvrH3hTydSoRQ+nmJF2
	EQtQLFPQ+W/2vF5X+rOgpxUF5DuZbXDHhrpYsSPuuylXpF/VxqBLfUmRShB4T1VRaaW5A9uAC/c
	wMvbixX20xtKiqMs7vumCCgP3pttgZ4psFAGP3zxa+VMmcbI5xmTtVkEDzwxEhSIDFCF2ZSzK1Y
	NQZLYKqRYV4qOyBvaUSLIgphxY1YA5IpUIcswOfQQ34iGTl+RqDM2gEeU7DrxzXkrlrdxdmJwqY
	M3YOdAywFb1xrZgQqd8kPRExDvwoFnYKCWQXZgHnTd/8uBh147lhKf9hlv4LftFc3pauFZuXLFS
	SlZ7VitFX2kBRXV2D2NcuVDwA7zte4exSj/YjUBfH/QcfOgbRcwBj01CAeOIY1p9OwQUioi2aAT
	3jnJ5xbZOZMKIdPOxwVVZZWNj3PGHiMogqMfoeO88jumUH6qaFVzdy2e3TuTbKfPuq5BcKEJbmc
	0OdUqL9umL0lTAbS3A==
X-Received: by 2002:a17:902:d58a:b0:2ed:3c60:7ca with SMTP id d9443c01a7336-2f1ba1a3281mr77059425ad.40.1796570240603;
        Sun, 06 Dec 2026 07:17:20 -0800 (PST)
Received: from CanCanNeed-2.local ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef36sm37010955ad.75.2026.12.06.07.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:17:20 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v4] net/smc: serialize clcsock release against CDC
 receive path
Date: Sun, 06 Dec 2026 23:17:11 +0800
Message-ID: <179657023158.87613.10037394445377927017@gmail.com>
In-Reply-To: <179643993329.3146.692765287538829589@kernel.org>
References: <179635082914.26472.6075133370101625319@gmail.com>
 <179643993329.3146.692765287538829589@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the detailed review. I have sent v5 addressing these points.

On the first High issue (abort_work deadlock timing): the analysis is
correct. Moving smc_conn_free() ahead of the clcsock release also moves
its cancel_work_sync(&conn->abort_work) ahead of the lock-drop window
that previously let a lock-starved abort_work complete, and
smc_conn_abort_work() does take lock_sock() first. v5 cancels
abort_work with the lock dropped in __smc_release() before calling
smc_conn_free(), mirroring smc_close_cancel_work(), and compensates the
scheduler's sock_hold() when the work is dequeued before running. The
same sock_hold() leak in smc_conn_free()'s own cancel path is fixed as
well. The remaining smc_conn_free() callers share the pre-existing
deadlock pattern regardless of this patch; I agree it deserves a
separate fix and this patch does not make it worse than those paths.

On the second High issue (smc_accept_dequeue()): correct, the guard
does not cover that path, which never calls smc_conn_free() and
releases the clcsock of a never-accepted SMC_CLOSED child under the
parent's lock only. That is a distinct pre-existing site and I would
prefer to handle it in a follow-up patch rather than widen this one;
the commit message already scopes the guarantee to
smc_clcsock_release().

On the Medium issue (tx reachability): the fd lifetime argument is a
fair point and I cannot rule out that the cork path is unreachable in
practice. The guard is cheap defense-in-depth against the same class of
dereference (and the NULL case), so I have kept it, but the commit
message no longer claims more than that, per Mahanta's review. If the
maintainers prefer it dropped I can respin without it.

pw-bot: cr

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908932;
	b=My3suZkwY3Mw0/7NG1pFNJG7VR8UpKRVZ30rBw994GfBGzZDG87h6Rx2N1zxxdAzAuc1
	 IAcCXMhRagZCtQpgS5Gx78mWcC6PORDjPnd+D2ce+X237yt/5TvjSHylRnY1zVxeYSRle
	 e7JS7u2vaYKE/dHvi5r8i+jyHHs/9qJ9S4bAIBqYYHX/KduE1rj0XnI3T/ptmrZA3H8KQ
	 NULyHDGLFuSHlS4ATroKLGa6JvAu+znZ4Db1KKetSeo7IxrR2fPEKc68V+6TZP8vsG6Cu
	 c46hm+3Z/u8tqli9TQ4pTexPIr3hH4MRzJQG/+jJihsPKpTITee1qA66sDtsqd269Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gi3Jt4J1oAyk9pTZzUwjstDWis3vIHxcWj2JaPw5k/U=;
	b=LrUf98DQ7bF3lLbIF8yWPnpvDnwN+szpuiaf4qQWZ1pTzSKLrKy+Amq4JjXFVBPB21N9
	 NvalvVlr56va6iSMv4lkNuJg0yf0rjg2MfuXKDLG6+m3jbl5VCMwmJDRJ3fuoY9+Dh/Ox
	 5YAh5IvBysugLjt+BoR8F5eoSSmVfLuvQNJTYUs37a5BZhN54sC9uA1AX8jG7X7+fX3xV
	 uop+vcr/99tp4OVrYSoEakufHst6Sri8V5JvQvg+suHG73tccz95US7+AI8+a+X52uVT1
	 jUP3WuQk3jTNWDhUg8hczzILyeI7AdwC+BLvLUa43Y1H/fXAG4B8VOW6yJL0FWz1sIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/z7ijNC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4D9606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 03:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/z7ijNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9CE1F000D9;
	Tue, 22 Dec 2026 03:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908931;
	bh=gi3Jt4J1oAyk9pTZzUwjstDWis3vIHxcWj2JaPw5k/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/z7ijNCDcB9a9IoO2Hl0IZfyxmIYVmj5J2Fww3/FlHJBFc2pvA1NOJkhFjqy2CU2
	 uW+8rB66vER6wFlZIN3j208HzhHDxcalsjMPq4f/7y3eJb7Oz9zCQiuyIJxRCzobq8
	 Y5rOL9HvWtCnbDcOfHodijHhyJbOVx2NdfBzBu72la5F3Dk2DC4FFct3QOAIS3XS4j
	 94L4Ogif3iNOk0kT6hvZTVXJV1T/qX634/S7h2zVUEtQ8yWBhC7cGuoDTyBEm66oMc
	 lTobMqI51GCxv1sRi/3a9VgrsTyvC3QRmbaenG04G8Ueo2suCLU/ZMPRSKHD6PA1B7
	 iJbbA4nFKmv/Q==
Message-ID: <sashiko-outbox-283666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/rdmavt: remove redundant
 smp_mb__before_atomic() in rvt_qp_is_avail()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179790806013.1290947.2047155842901001176@otcaix.iscas.ac.cn>
References: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>
 <20261221075408.GD15982@unreal>
 <179790806013.1290947.2047155842901001176@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:08:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/rdmavt: commit message inverts smp_mb__before_atomic() arch
  behavior
--

commit 0c162bffc892c958e61e564151c2328359efc017
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

RDMA/rdmavt: remove redundant smp_mb__before_atomic() in rvt_qp_is_avail()

This commit removes the leading smp_mb__before_atomic() call and its
comment from rvt_qp_is_avail().

> On closer inspection, the slow path
> already provides acquire ordering via smp_load_acquire(&qp->s_last) and
> the leading smp_mb__before_atomic() precedes non-RMW atomic_read() calls
> where it has no effect on weakly ordered architectures.

[Severity: Low]
Is this description of smp_mb__before_atomic() inverted?

In include/asm-generic/barrier.h, __smp_mb__before_atomic() defaults to
__smp_mb(), so weakly ordered architectures emit a full memory barrier
even before atomic_read().

It is strongly ordered architectures like x86 that define
__smp_mb__before_atomic() as a no-op because their RMW atomics are already
serializing, which is why it cannot be paired with atomic_read().  In
addition, INFINIBAND_RDMAVT depends on X86_64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179790806013.129094=
7.2047155842901001176@otcaix.iscas.ac.cn?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778732;
	b=Rg4Eh+bJuhx10ZybGPtfOxxWS7o3yDIvMZjuSJmFPGuf9JGdUTTLuL4rxR5sN/rd43SW
	 KzawyFibcuznOPSsgfT8cyYd5l+nEbquv5qXtJ5G2kr3/58LE+QQjjQNp5xz/RpNHXxwZ
	 Twj/hRowWYFa264Yi9DqDT2n6i/jbsyoWKK2gLJnewDcENCrAcG+/AOKPm99jbMLOZefS
	 5WTpFAbs72APMcdrazIRMLzNvKCpIMBED0VRGt93ApLwABs6PJzyIFsr0TYS1yZ09JRv2
	 lH9D4SuJinnhXPuliuM3NPFtbv8riQsRckZfTaEEx1xK3KN0UtEVLIQPs+pq/91nf3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=miX4V/1JGT9ek7pCGWOB6IvFJb0OMvzbZDtxzRMwavc=;
	b=Uwr3l3jQsDvVyhDoquDVlCUW0vfrsI7Iy7ktQgoYbzyPG+lN6ckCqimRLeUrorRpreMM
	 o77eo73qFeSOwLPSwYNT8MWUs+tupvihYrxbAM6oDdEpP0TLpmFCq0f0eBnsqhQiDFugS
	 BAaLm0WtgRxr2M0P+VxyzYuIeQt4/zyuxNtha7u0BmPdQVkZHehuMc26k6C+rM2DXfPnd
	 G0yU2T5OIUMG4oeulTNBbgLwzHVU/XkIUL7KQhUmBAWmLHiaxAVhx49T+QzXoJbp7ocVi
	 BrJG62K6C4bKY/0+vsJNBQgXevbHT6kxmyW55OAXX0DWr0Lg0UvCIn3RO25Pq6GhB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPzoNpXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610E3606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 01:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPzoNpXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283421F0092B;
	Wed,  9 Dec 2026 01:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778732;
	bh=miX4V/1JGT9ek7pCGWOB6IvFJb0OMvzbZDtxzRMwavc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BPzoNpXgif0iIdfNBs/2HJyfmBPpuYTVI9VUD/3V7QBjPMSXJVKDznJv22GchD9DX
	 CbMpZ763UfRg/2/9JhQDYGwAjGhWrVg1ajCfEySbtUfADzhLdSIEl/GpEgSlSNgqa4
	 Zs0JGW9MkGgl+KdBI5CyQ/MTZhO2xEAr/NWkVE2hZqOgFZ+DTX91VsXenBjIBws4uz
	 01WV8KQLoaYvBRhtyHKOritWQp3mPgck5ofULBhrMzEBnIuXKBPgvhBUheD/HX0Mbg
	 FlvGptUhMYrCaJjSgbreMfRlU+1Uzfe7n8yL3lzjLWIvZczv+EIkE1V8nwKykQuGNg
	 cmIBdaO/YVFGQ==
Message-ID: <sashiko-outbox-257768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] scsi: target: iscsi: fix Text continuation handling
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 01:12:10 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("scsi: target: iscsi: only continue a Text command th..."): 2
  potential issues (1 Critical, 1 High)
- Patch 3 ("scsi: target: iscsi: free the previous part of a Sen..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005237.4176=
6-1-tomas@solveintelligence.com

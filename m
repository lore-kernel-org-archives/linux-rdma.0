Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743036;
	b=gGSltbJa15NHNbXe2WcXmQe6QfoT8xU3/bC29vc68oadHyu3jksy6c3THo3yhpM3s0w5
	 yDPZUI8mkaYR9Hls4eDlqGolzFn/zkiEtyVTcTWoVtFTCvga+J9W4QN6HGNDOTIdS/s69
	 lZygJKVSR+s8yLu0unR/t6Gstt1cxDxa05ergKrXLHN4uhWlZ4mP9GOkh+kdz4y5iJx06
	 kmH+ejYZnLQM3LUzvsdXwMGByLcDPDGdr1GoMsKHMP+8K6uIHkGmfGdtT0abF+5YJLHPY
	 //mGk2aJsKKs0YfkrSBOYcCIhaNDfjbhRsFKPKNOzJh+JQasg5wKQQ92yzHPCTfqI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w9qBHhsLGbpHwmjvgHKQQttkSlpmX3RZeRDERlB2t6s=;
	b=R1s3dq5B5akPjdO+vOxSqavf87Sl/+tedjh3NDbJw/6JysrQXlu/4Q/laM94A8f1RQnt
	 tISfmJLAsq81mUHCv7bP5Xm5mHe+3RVFEx2g7/L2ApQzy3cVReeAXfhLkQFBH8OipPxGo
	 M7RWg8rWNjdPGDl50ViNssIl4FhmRRbyP9HZMu9mYm0mek96OjhquI5Colz/AgfQAaftu
	 knncfuCwWygLQVCDG0QcDv/7HrAHf5EMJBkKtFSWmnrG8788eu0QX9UIYGOw/K14utQey
	 dSvUsukEUOGv0MpFooaK8OcTiFbNBU12K974VwtNurIQFtFFwUkMlDjmRE53xEof78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww0L5alc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00581606A33E;
	Tue,  8 Dec 2026 15:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww0L5alc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755031F00A06;
	Tue,  8 Dec 2026 15:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743035;
	bh=w9qBHhsLGbpHwmjvgHKQQttkSlpmX3RZeRDERlB2t6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ww0L5alc0GcCQRG8taB1YHw+rciDSOaeG38X2KsPMFtWvYq5T3um3VxQYGpu2ooHU
	 XOYt+v5GTLxeZgLi3hqCmAaoV68+fOWwOtzCBFeXvDfAMnKnwI9d+XHvqSHwsawnAg
	 +knacwrOl7dienMuyLWsq3qqLbLtFwxnS+a0cKHGNAbKXfv6PP8nSVLe8UVji2bFLg
	 oU/kkTqS48iBm+AlFQddf4gBx2ovFmvNarpG5vr95+H0BjZyCSraBMRo/tmPULXl+y
	 MEPr9GZ+jX1L0X1OjANjX5kFrUbsMactZaNogtJqjvm8TBhHy5g+45+OXJbuye0ygg
	 bc0/r5CifhtVQ==
Message-ID: <sashiko-outbox-256866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 1/5] net: mana: validate the HWC doorbell
 before ringing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.1@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
 <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.1@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 15:17:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mana: commit message omits netdev bug-fix discovery and
  testing details
--

commit 1de4312e9be1e3e07da2dd77076fbff4e7c3e243
Author: Long Li <longli@microsoft.com>

> net: mana: validate the HWC doorbell before ringing it
>
> The HWC gets its doorbell page from an initialization event. Unlike a
> registered device, it uses that page without checking that it fits in
> BAR0. The EQ can also try to rearm before a page has been assigned.
>
> Check the page before storing it and skip doorbell writes until a page
> is available. Fail setup on a bad page rather than waiting for another
> event on an EQ that cannot be rearmed.
>
> Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")
> Signed-off-by: Long Li <longli@microsoft.com>
> Signed-off-by: Wei Hu <weh@microsoft.com>

[Severity: Low]
As reported by netdev-bot+sinfo@kernel.org on v13 [1], this commit message
omits the discovery method, reproduction or validation status, and hardware
testing details required for netdev bug fixes by
Documentation/process/maintainer-netdev.rst.

Those details were provided in the v13 discussion (found via AI-assisted
code review, not reproduced on real hardware, and exercised in a userspace
test), so should they be included in the commit message?

[1] https://lore.kernel.org/r/179609811780.3305.13441355847769906346@kernel=
.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v14.a50d19af5d5=
945c699eae0cbc4b94128.0@linux.microsoft.com?part=3D1

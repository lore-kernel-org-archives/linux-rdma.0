Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378147;
	b=zzMbhAvmtB1MhapcHs8aSZd8bxWBfJq4emVCMQEe2xBNM3RGZSIDCwJTeJn2rfXuMcvh
	 8A8jRU9QTX/ArAxZiAMdKFXAjWha9TSmOR8KXBYb0nEzsGrko3KKOc5daPBezSTTiiR3K
	 VfrM0mDMC1WPXS/cb8r9AfuvYstQf7e81QgrHDyba5qq/YvFgC0e4a3ZMCGJCXMAQoSZ0
	 lqmLtB7bkwX6oKuH6BF9m3H9UbJxjsp/xdD2L5RrQdzZkzUR3W9nz1+3jaIX8BEbExSoQ
	 UA2G3vECjNIQCk3sqRt7z4Atmjykgel6Ib0SgGLzouUxAafdFBEXddxGSNxxWd33b6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OWID4l/brbxeYJBe7ZLwVFSOKg/4BszQ4Z11xWGoT24=;
	b=Ru8/gi3FPuErb81U6I+wuObeqdiQDOPeghwTicgC0milmFeqasvzx0INQwtRvrL/qH8x
	 DnVnhhOPU9/QpSmGwTwcMvzn6fnuj+loR7FxhrHWg6mj/qwzxzPtUX4o2vhAg1wWwCWMg
	 LLPgdpp5HIOa33oqsK/CUEArlIE0XqkbrCf9hUCnYRuPE75MFrP2weY09w/AbxROEBsU8
	 1LUT8xiVETNxklp9Qg7YYAtM67UJVfi1CrGZi1yJcPzlLP/lfGEHpsuPQt+ICGytI+aQ5
	 D3LWlhOVGdkyxzd0PHQxfKKpo3Cv1xDRGLU/zPORovrrOYKgq+QghgMN6F5NDBmyBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY6Htk1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FAF606A326
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 23:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY6Htk1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7B11F00936;
	Tue, 15 Dec 2026 23:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378146;
	bh=OWID4l/brbxeYJBe7ZLwVFSOKg/4BszQ4Z11xWGoT24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RY6Htk1Yu9DGhvarHCKzCqjR8EHo0plsHGbb8T/i9tlzQ38zwW8sU2qGUNenLP9hz
	 fCo4Ec4qDU81NmAfEntnaT+00wRl+OdWZ2y9tH+N6NWaaTCgkOUfKRvOweAPdfPtcr
	 2b4Tvph4W8JqQpGJN3yC44gFBkzWkCRhTLESmLGxTLX/ECxxcvDJeDJgnh0SeY7b8W
	 1E/5Zw6+6WW6eG7H2PuEcDG+dXL6glA9uNmgAOWW9CrguO+zWPnQQPQOH1RqOvEe32
	 D4S0RB4ggs/PYXtGi4gpmi0fnCxM4SqKQLtaq0Tv7bMVLsVH5HXjHw14Q2JFw0w2ds
	 GiEvB4XDx5G2w==
Message-ID: <sashiko-outbox-271629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
References: <20261214234204.3449583-1-jmoroni@google.com>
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
Date: Tue, 15 Dec 2026 23:42:26 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("idpf: reset the device before removing the RDMA aux..."): 1
  potential issue (1 Low)
- Patch 2 ("RDMA/irdma: Wait for reset completion before releasi..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234204.3449=
583-1-jmoroni@google.com

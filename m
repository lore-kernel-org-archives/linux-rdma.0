Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743832;
	b=BLiqcn2S0SIUVZ2YPGLdZwDypzjiE7baqUoqcO8x2EZPbysU83E7kFelRf/mFaM8qsHC
	 HEgS8qDtqesa1EqFF+DWBpPMt7ag8228f2CZuzQMCjxHPNcsLttOboiDs9bsKozKTyrXE
	 VFFyaNGpZNFPO2EOExtDMxh83v6l7UE5+N8+ZlzgfH0p2HBIlekiGh+IdBMd/VpENeQwm
	 Fcm1cT6mHF6I63Uvca3PPhjW9IaXWNE3DWV5t+c4vqDJ3wbtozn7NZFYSFHIYCMhrv0Iq
	 3yzO+HlbwvOvc+vulMKXA0fXoFutJYwvCu0SV6RnbV7lVLVGzJ9fR40D/Ff3Cqyqdbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+5tFU/K7TtT/mRawqARTGlvqOVdaiYy0/QDwgWDddtg=;
	b=AsJgcAlAH/eZtzui4xoPXvIDwI+Wyx6lPe5lsO3UPUmb+RhRdV+pdSVzSOUWP3eP9TFu
	 BAMBlPSkZA/4W0w/0exDFKuBsboyhGmNbpABvZOHVTE2z8KXHoWXqOF2W1pd3hyhdWE2v
	 OL7wD4hNf3moHCnpjuHD4/cOoCrCjASqznxcmbzMiJao++NaIz180JdrG1DEWwD+mFnxj
	 J3DKK/4nCvTDrSdNRiI8KfvYFRDJ26EiPXR5sYqOTY7yTnwAAKUYF/8GTxI0k8JrNG+mX
	 DCOONHMOkx+S11oPxc2n82fGFmv5EY0BvAqGPzkx3wMLl1XsPfKe4gtiY3siH8fjaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAmybHr5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA5F606A685
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 19:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAmybHr5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD181F000CA;
	Thu, 31 Dec 2026 19:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743832;
	bh=+5tFU/K7TtT/mRawqARTGlvqOVdaiYy0/QDwgWDddtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oAmybHr5NV+ZFycbb50ew8o1MhmLaaMCALgsD/UuLLee8SurZl9DvAGWvT74+JxmU
	 aHMEF+0dtUeaSaTFj+KPabBQUSf805IvyrOZymfgWTSCE2XkbPesJxEygzZ1epOcTU
	 nBDnFBIHHB1mzt3fxmr8DkM53/wbR3Wgjvx70eMEyv4e86Ea/jetgpPjsz1jIOivgv
	 V6yWxyn/wZCzwMBTx8xHl/XjxN9q3rc3QpnMBSwaFqfsAT3KlyCmK93sGQ8LAz2XMn
	 r8a7D3VycJvVNf/bCCLizEO+R9XbP71nWW3A3kHfODonYSK/rV8mTATPZkecVUDu5F
	 sONlOqBB6bc4g==
Message-ID: <sashiko-outbox-294166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V3 0/2] net/mlx5e: kTLS TX fixes for WQEs in flight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230190246.2054998-1-tariqt@nvidia.com>
References: <20261230190246.2054998-1-tariqt@nvidia.com>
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
Date: Thu, 31 Dec 2026 19:03:51 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5e: kTLS, Resync TX fully after its WQEs were..."): 4
  potential issues (2 High, 2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230190246.2054=
998-1-tariqt@nvidia.com

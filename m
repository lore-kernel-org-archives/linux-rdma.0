Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846146;
	b=w6u6NOKd6ylKuQiCa282JtjevrHAzg8FjMXBsX2fE05NNF0tI5NPCnmWx2QxubEWHpgU
	 AYs9nJcTeRAhKJYK+vjg72MzyLL1kUN43k+s6XnFGbnkdEnkqOCbxkm8dOZs7U4mwsb+L
	 +4/K6gKqhoalTwAAZrkaqvrGROItqfuILxDsiTrxuitZoXMUxycmr8Q0u6O8XuJr6XlDs
	 j/Rr1Sa+NRQIj+T7c38akejVPtV97MnEoZItl1Qocoax/sGachA7AQIkXI5WsITXKtW9T
	 kaHZ08Lg/I12u+RP9Fvnv8hwm533PII4HlSs0fiWFS/bJ2O4vDlX3iGnmSm7N5BfgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7/UNOIl4kq1Fq8/2AUTFulmlhL3u0DUz2GtbpmR2BDM=;
	b=FcFzNcXU2i4N5/GVLBbnHYvzkYM4BTf8pe43uxtF8aMq9PZCrwUO/8LddMSPe3VeRwSj
	 mhJeZxptwmurWlmytMgea/IXCEN0pwDkg+hGHyhCQ4x74cvA59BQumn5CLHRY/q+zLLIm
	 fqc3MbpcUtegos8yplrINU4SlfIiIkUu+cEN/8RyTjKOZLFZ1U2qRIKFlkhN7bSF1IIAI
	 hBdWmJ7wwEn3dU7NZGDpenATS23HPJ1YDwUeUT6WUqFyo11TRs+D+MWH1BWEWt8bpq0ds
	 MbPOsXBDIUEZnkP0mwY+hQHJ6+cB3JmSMhK7FjOswbX4W+s6OlVUiVB+tO8PBuMr5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fb5q7Ig9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9D4606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 19:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fb5q7Ig9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC381F0092B;
	Wed,  9 Dec 2026 19:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846146;
	bh=7/UNOIl4kq1Fq8/2AUTFulmlhL3u0DUz2GtbpmR2BDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fb5q7Ig9l16RKeUOHzzoTijLbhKgRfAuIUsLz0L2KiIcqJS5XMEdkDb0c6p0o636t
	 V6Aft5XG3onvLE2dat/LH5RNOARqbKLgMXqam/DmS4CKnV7HsoGytPRe+hqQdmHct5
	 wgghZGEZLFAG5Dr1RqlYTThXJ6oBM2aFbCz4dUylufEPIUyIRLzW5fAR2paugBxtAX
	 JldccU1RoKRFP8O90cP5xxoC8RbOCGO0dqHpKYUUPHRhxk4Wxl+RoUoMKGcHVq9eSN
	 IbSMmcu6tcZSYva1LyZqRWjnOsi1z6PAnGfzRY3p74/hkhfaF5CQ3pezpufzEvvo94
	 rXZy8QiNYaJjQ==
Message-ID: <sashiko-outbox-259571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2 0/2] net/mlx5e: Fixes for the UMR posting of
 striding RQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209191908.2204440-1-tariqt@nvidia.com>
References: <20261209191908.2204440-1-tariqt@nvidia.com>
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
Date: Wed, 09 Dec 2026 19:55:45 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209191908.2204=
440-1-tariqt@nvidia.com

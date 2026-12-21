Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882573;
	b=1AMezXHrVZNHKvO1Dai+qct7C9j+5Z0GdItdrsjwOBXXWTzve7zCFN39M47gi8DQcEu9
	 51yjySDXlW6eKFBWKUFJ8iGMT3O00ctOxsKiJW6s5dw6pCbhgfiOykLMsblTzZoC/pvbo
	 67m2h/P8/dUCf0uMMqqLnkF8egxuMQ9xHCWToOT7/fPAc9LpL8h7+jAthYqELN0olw+VW
	 1Pc3jNNimNa/fX3xO1nSlRT5U1+V7t8bFeAu29LLwEq+8Irn2xgyzaA8h3W1GaXtttzS0
	 y8sUvfAYnW0FmUOvAlYxpDIRdWtBL1vIuV/oPaOYhM3FFEWAKRKoTDflWq4UMAlkmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=emsiQZWrzjg3hhqCYUna9RlQTK31RXai1ic9MsFs7UM=;
	b=0ycavJuSHhO8pofGCyxVIjMAOo05Cp7fsxD9G5PKaFd2OFNycMBI+68stc1qXXy2J+C1
	 VdkhpyHTbBl4EYyaccU1Rz8KcKC9vpDr/A6F9dcYuevxO1klGl4oGBno7yDbnukepEosj
	 R5R+gJLrBYQlBgUMhRixS8LJxaFKJC86p0S2d0ynYYsjdDKnHtBGW2yr6yG+z2LeiN2o9
	 nOWVJY0MJAAjp92VKvchf5nzWVbCn7brWps9GVzSfHZffX8XTMhaUKGWOq925Ve5V0POe
	 YWQUZ1zL8DcLxW8qmKgPyYQqgV/+CmUMbAc5wXMUDf9SyD5iyF4BVjdK4gKzqSQezBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igtoCFv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1868606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 19:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igtoCFv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DAD1F000D9;
	Mon, 21 Dec 2026 19:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882573;
	bh=emsiQZWrzjg3hhqCYUna9RlQTK31RXai1ic9MsFs7UM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igtoCFv+shboZMlgxg4HlzOFx5KWn4EL1t/Cb4U9Nw4hFBPeExbc3Jy55ZTR4dnId
	 bQB5f6gKjVGg77dJRvH08G1eWjBuekhuVhmOdBBCdAJF9MTGskH+MU16qKoS6BRhWs
	 ycmYk7/j+Zi6nexZx8odM9uX81y6G4qUF7zUmdsbua8G2/DO4R1jpuGJXC4tJ1HNBw
	 hE38QEU6huCz31Z5KmqckZvpAshpDNX5A46CzV6EojTaHMLlfn6SBJfdov+q/SC532
	 mC4xLtkyHtfJRKP9pvFIhX1hDk7f1efz18oy6frTMyUeXFzJCm07vXXyKumCmmgYfX
	 y9cO2fxF/dlLg==
Message-ID: <sashiko-outbox-283031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] RDMA/srpt: Fix srp_sq_size
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1094-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1094-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:49:32 +0000

> From: Serhat Kumral <serhatkumral1@gmail.com>
>=20
> [ Upstream commit 6334cdf33fc3c47a8e90af8ea492ad0f75c6d51d ]
>=20
> Replace "Shared receive queue (SRQ)" with "Send queue".
>=20
> Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
> Link: https://patch.msgid.link/20260914130536.19769-1-serhatkumral1@gmail=
.com
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> Signed-off-by: Leon Romanovsky <leon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1094-sashal@kernel.org?part=3D1

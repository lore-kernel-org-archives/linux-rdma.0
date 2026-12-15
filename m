Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361159;
	b=Tv18Tl2lAnNITRoSwU2xJIqRuC6wsBd+HoI0WwVFK5pwT0KVogZGwTKil6dfhuia1Z2D
	 wVviAM+YW7yTidpexdx+gXlEfh0qnjBfc3248C8+KAtpQAzDhLjQZG85Y+w5vKPVv63Jd
	 rsCfsp/K7yxpO8cBSJmOPZQPMtS99nukzMbbD/goDD4r96Klj4AY8mCSo/y4ckvQtfKN8
	 ZKsqQ6L0L+kwbEm5QWWc7bS/lTp+KNbBQf9+XJD/Hi6u11G50cQiyq70wSWLKgm94ZXbP
	 j1B70iDi32GRlZlfxtQwkrZ+N7iavHOAzMdy6Udttyr1DBufkJZuj3uKiP6jVzDmpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0woO2ETYZz9FpJfFotfeFLgrm7jj3oDCdnKCF3RgOyI=;
	b=OM/GTSkf0OVQCg43lXjutA8BxdMhaqgRMSzlf+J55BtjFqHfOlRskSZxT6y0PSwGLLC9
	 m79IlfrZwh9kuapmuLle3iZ/uUvVGjLejyL546lWecZZFgdDyVHkFjS0GoWXI9sR38cYn
	 in/GXw+/1fZ40wufwIYwB1bBTF8SYTzkyjPMNtB4F0TshedzRNePRiT7oY60FRRvQoNuI
	 PYLMIgdAeO0DBinvCcgfwJd8sXlzLHIy3GDxE3tBOLtMl813G5gNVBVybCajUWLX9hzF/
	 4a5qA99t8bPSMAnMStM0w1tSju/pzMz3Y5mRfmr8TMpZiKZtRCnpAsenneK1NNs4qRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpDI4lQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595F8606A324
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpDI4lQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA2E1F01565;
	Tue, 15 Dec 2026 18:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361159;
	bh=0woO2ETYZz9FpJfFotfeFLgrm7jj3oDCdnKCF3RgOyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CpDI4lQyDRQ+tPyse7a2quV2bhFGsHUsj+IZqoIa8A9K7BcXB39g7eUpw14h40l2x
	 KPCWHz5UjH7CDqE8eZn6HJRxXhy36/XM4tAYkNt2LklUYLi2yQp5DBpokL/rqA6CbU
	 VKTz0WJQ4kgWf4BtpAsI5ix7be7iIaHQjvWoGnWX7GoMH+ussgi75n16d9fKU+Maw6
	 7lAx8O5j7lwZONOYs4r9WbOTX/wsubUpaPuxe2gTCTmcr6AKw7Tc22L/rcvXt/bfvX
	 1W+yIVvK1Ex5NPM52mdcguwSCMCFghAz4R/mMy21WGVO/KYu4s49P0s8oxqDjctcHo
	 jV3k7wOzXSfyA==
Message-ID: <sashiko-outbox-271300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/4] net/mlx5: SD, fix the vport metadata of SD
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214185738.523873-1-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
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
Date: Tue, 15 Dec 2026 18:59:18 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("net/mlx5: SD, set up the group from mlx5_load()/mlx5..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185738.5238=
73-1-tariqt@nvidia.com

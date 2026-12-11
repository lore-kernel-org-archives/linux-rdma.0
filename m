Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984901;
	b=EFz1DnFhTiG8Dt8mb983jvhpx2/tb6p4OnCxB5OUQzdg47wkimHg7CfNWDnA+iyP5/ED
	 V7UEIzP3T4gTQoNDfNi+/7dy9cRyrhR4o0oW0NszZuqImtsBJLbSi7zba0kVYbGLFOir8
	 GP5D8g8ypKM08rGOyASKArC0YAIWZRD2GbQJMcrCgAymj1zurF1/W4wNe2IU/KCAdWolt
	 xO0hGWHYZtrQtN/JcFpNQpPQoATXpBlTgNCEyus8TEfbWymY2jojJsuBCpJVQYZZVpUqf
	 cx/S50sXnfyyWvi2kqR/TbnIh/yFVcJkRNPGVHByfiHKvrxor8qkp1nmOJ7dC/8hmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nx+kIWNLhXDX6QSgMxZ2OiASKp0W+Mk2mUqI1xVUx5M=;
	b=LvP0Y2xoKlrzxNi9mQPfvY6i9u09Boe6gbLXb2o1g3Ss4mu66ATBW/A+6ik/AfU4/AZj
	 1p0Zi8IEBaUvbp56uOZdnzzaB8QRg/5RAAPMXs5JBqRrCe0yI1adoRVqVLcNNL2FMCufJ
	 pgx1P4Iteyck2HVqEsx7ZEYTWp8vuWv2mAfAUICS1/xZ1jRoUeJGNiTV6xWC0kw28GbZF
	 ts5t5CV6mYFzHN5vu3AT6vxh6Dy0ri0hQa511wI01fpOSwb2RmHTx8BdWI4jftmZaSOlL
	 lR/wgYQ8J0JgjBDA3F6LADJO3vGHA5iWJ8w9UO56Ha6ANA/Y9X1JesaDKeCGoFrrhaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYZ4Wiji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1A8606A325
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 10:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYZ4Wiji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536A51F00A04;
	Fri, 11 Dec 2026 10:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984901;
	bh=Nx+kIWNLhXDX6QSgMxZ2OiASKp0W+Mk2mUqI1xVUx5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BYZ4WijisPedYE18ispRnckDjn21jcADuTWNg3ns/VXN4cIlC5nOa7aE1UQNiN0um
	 J9aN9AaQxpFFvhkbYZ9VQjXuLNlN568vfVAf/ISxVnvz84LB6wiFQqX9TYv4BJRQA6
	 ZdwSxhSas5/IgpH952DZFjVGGmDJDagBcYJFiO3HVG9tnfDMOv7JfD5FlPbD2kQETB
	 egjzL3JalOvLPWHMko49/uu4b9HMrUc+85HlKtmzmWafz66cTplW7PvtENZFync1mL
	 OzbWFPymu7RTEPT9NPryB+hXJ0Y4RmhNFz2B4SehOuA94VzHpR0JlwAogaZfDzmv2D
	 Y4ghVvXYiftcQ==
Message-ID: <sashiko-outbox-263089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net,v2] RDMA/ionic: sync the query QP buffers before
 reading them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkFNRCBQRU5TQU5ETyBSRE1BIERSSVZFUg==?= <linux-rdma@vger.kernel.org>
In-Reply-To: <20261211094810.26587-2-fourier.thomas@gmail.com>
References: <20261211094810.26587-2-fourier.thomas@gmail.com>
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
Date: Fri, 11 Dec 2026 10:28:20 +0000

> ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
> written by the device right after ionic_admin_wait(), while both
> buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
> at the end of the function. The driver may read stale QP attributes
> returned by ionic_query_qp_cmd().
>=20
> If dma_map_single() fails to map hdr_buf, it jumps to err_hdrdma which
> unmaps hdr_buf which is not mapped.
>=20
> Unmap the buffers in the normal path to synchronyze before reading the
> buffers and separate the error path.
>=20
> Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211094810.2658=
7-2-fourier.thomas@gmail.com?part=3D1

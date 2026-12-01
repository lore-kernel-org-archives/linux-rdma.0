Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110096;
	b=cM6bPqiNtRslxqZ5e1wJ6o/9yXpSfcABAtj1Gr9+W1w1ml8jgCa8SAOF9ieWWtoUIlGF
	 e+87LQEUyg1ZFYvfqXhMFcO1jGVzZ4CF3+57ZLM9I6xvGFb/PeIruPVlHfqp51hPXZsXj
	 tDXWrv48p4pcVriHr8rl5XyXEUOKub1RL0r/4vVR8A8JhdOXzex0Dly3qdEj+XXk85oOg
	 g/GCu7L3RTTIJIw8WURys8Uvhlr5Ui+JvGAJVXckKBxE6ciAdle0RTPF3L1mBRhp1AM8K
	 qJWHvrEhHb2+vciLJ1f972rO/DQtUfxsFTyIPxpwC3T/4aR7TtDy06INTWfDWrmA/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=u6pAYIWtCYVt8nm7ZCR5SyK4Ad7NOhkLxEPb6q2UFU4=;
	b=ZjIhiRuT7Hruqp8GkYfGddNcivCWToNEi1IDdyMd706IHpAeZNZ0iXcRL3frxT0x3EJb
	 prENcBNYP3QwrDk0KVlicvr6v7caCbyQneVqRtsm5qAwbi7v+u+mhfHOnoisQLKUaukpu
	 UMiOxkOkSL/j7FfETHsdKlYT2vrVgmpzXYwCZkCpaYMTrYJbtyMK7B6RuGQwjZ92OuT9J
	 uF0bQbcce4kQg6bMOdwpD4gWp5bn9oXjapFiLM0uouQhdtIoVKySh8d8jVCiVrhkZwaor
	 fYV3fTzOPN4QZ9jbR2B+4cbjkmUikJkgKulJUPbQ1aLClsSSwU3qWG9hPNbqRcOfGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owNhBPg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F429606A68A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 07:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owNhBPg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D851F00929;
	Tue,  1 Dec 2026 07:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110096;
	bh=u6pAYIWtCYVt8nm7ZCR5SyK4Ad7NOhkLxEPb6q2UFU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=owNhBPg1OTCKWZIQr+NWFeJ+nF+3CiAwLx/tfzRmLHdgy/TR9aSyeMHZ1+1myP1Ao
	 nky54ynsJYCE6ybzIJCnoKhU1x6FRCTWEm8CxFbhX3VzyaAhNbYJIG/N9OR40qirmy
	 S/anYe6O5jorhBNJhBrCEyeVqzNtCASBy4qNlE0wKQqgzP9p6TrmKWvPEQaPE8Ph/+
	 lSTT4pO4kkzGAZkRqQFKhtbNAjmQUR/3PYEtb5qjy1EDaBKHcBD0RBHgNma7D/cESU
	 rlPphKep8Sw4DM1QxsHd7bEfAXf41WVf+r0XggQTEODNjvJFuDelI0ULpqf61tHdf/
	 +L0fd4/HmgMLg==
Message-ID: <sashiko-outbox-242771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 00/16] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:28:15 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 16-patch series:

- Patches 1-3, 5-12, 14, and 16: no issues found.
- Patch 4 ("dma-shared-buf: Add dma_addr_list_to_sgt()"): 1 potential
  issue (1 High)
- Patch 13 ("iommufd: Map DMA-bufs through dma_buf_iommu_map()"): 2
  potential issues (1 Medium, 1 Low)
- Patch 15 ("drm/xe/dma-buf: Export a dma_shared_buf instead of m..."):
  1 potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 4, 13,
and 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dmabuf_sha=
red_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com

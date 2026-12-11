Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987270;
	b=NeFlkMe2bs3IyRa1R8tR6EBPsY7CkGzEZC6QJvJnr3lFqi6UAUyAk1gO12rN9Xzfi9Kp
	 ISIxAgvLpotzvy469DxNO85eDZjIbsxy8fcVIlTxzbOAI79t/hse18M6YNIBDQZNzGxct
	 5ufB/eppxr4NjH1J9F0Orqqrxybr6rC3t9CT/MbsQ3kwN5RccVpBNWaKxAXBEm+tTUFxj
	 Z3TklORpbtWhWXXLiFzpO01q9S/w8f31bk19FuKt1NxUbCGs+AbQtR/V0bzR7rXvxIj6t
	 1b0e5hq3x+8yXht9ycSiz9e5yM/CzT7pU4b53I/mvwB/KY58M08QUWkIKXAghJoiRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QGqtWaUyTvdzhpeQZ2OK9yC6sJ/nJ57xe0slqcmTr6c=;
	b=cdD43f/uF10E8X767jzZ9J23vTr3Go7mEehaxMvTE5Adq1Z/AicyTz/OivZnrw98kBOc
	 GKm7q9HaFor7RYxNgs7i9H5q3BlTOEc7EIjWGiP3HvSgGMyZv60L78tF6tvu/Ay+Z0b2p
	 4snKbtBavkxMaQXroaDWYSkAsetZbLdrRotncyI/NNxpIuXZJU6pEiGd+pj7PzoxPnL7W
	 8E3XAQmlibQD4tNadHDDkTKmaNu/xhu/t7jveUB0IRMmA/azOPG8llCqjobjJ9+Wb92p1
	 /xTT8ZGF11gb/ZwJqwUerRFTHqNpJUTlSTxXJ+XGFNnFH5knILy08fzhSjNXqk7EKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2QKcIZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407DE606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 11:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2QKcIZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DDA1F0092B;
	Fri, 11 Dec 2026 11:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987270;
	bh=QGqtWaUyTvdzhpeQZ2OK9yC6sJ/nJ57xe0slqcmTr6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2QKcIZLk8NVVKbaL07x/0VZefDeeZZzIYRWaLKrLvdcrJxqbaF2/j8Tjoq2PYDnK
	 4tv3OEdU4KLzeWmVYSANEuvmIf6RAvTdWzpcZmfzUCz+crmquqZSzcfSr1rz8DSqAw
	 K3nPzcTT369L8mpYaYjKbt712zlKtlhfV4bGy/AjCQPMzMaupCGghExKY+HOs0GSmQ
	 DnETA8StgcX86gk/EYjGPoqd/8lQXJS8KTRiKetn4ggsTsg9fWFXXwieadGwYUyDwE
	 GfvTLlZfh+sJUR1AN2If9pyc6CvGDoscTRJPGHwDUuqmx+yJITaMe70pvYDeITzMPV
	 NeMB+YATPz6Mw==
Message-ID: <sashiko-outbox-263223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v6 0/5] RDMA/ionic: Accept CQ, SQ, and RQ rings as
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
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
Date: Fri, 11 Dec 2026 11:07:49 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 5: no issues found.
- Patch 2 ("RDMA/ionic: Use ib_umem_find_best_pgoff() for user r..."): 1
  potential issue (1 High)
- Patch 4 ("RDMA/ionic: Accept CQ ring buffers as ioctl umem att..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092234.1169=
845-1-abhijit.gangurde@amd.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216544;
	b=ca34A2txxqIwqRInkpTbCaujGUgyV4IM8P4T9XD61lFpJZaJUhOSxvuwUXJdZF+9CfEE
	 3VLl6krwjzEyu4vDL5P4ZOJKC1gR1t2G1EaeRDp80fp2TQnN9nAHCWCM2CIIo4XKuj2Xm
	 xhMlZMFPx9btjk5aFY7jkfk2+/afo0oV3MjN7jecIU4SZaivNIa6WUJ+DvfSkCoUoRcvo
	 QV9Tv8TKS9Gi3QQTd8wzNDmp0/ZTQhfNSoExkmRSq/E0AiPKkci0Bi1N84Jjw1thEJTCJ
	 NZfSI65uF8vjWJ4bU6u1CbNpIec6TXq6nJQbfsZdu6/2QsOGeXJ6m/xg3SXazLQPuNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Cc7dv4csOOtBYqRzO8uH73NJuUeNvJw6zaXs7G2+mGk=;
	b=2kuIjlTs+e5+7lvJWcKMLlyazbpIo2I5iQd4YDNEKjt1SKhbgKsLUR5vUqgOaPyM2tgU
	 6Ky8QrdpBWbLFif2g5YA6wzZ2Xd1R0EWXcIhq2JWlz0tKvnGGQCbwIJ70Ic9QbYR38NWR
	 jsj3Ck9bOdzTy+NShvcCgwXzcnQWL+k6fC91Ak13dfu0LHHo1tDhivy6Yek+YMvr5l3SX
	 V9EZ9PHiPdXdTZVL6YzDnEuEJD3rEWisSt3wxy9zeNV0q9hkOhoGVvR7je8H0MU2VvssP
	 WP+mBi+b9szb98TCHTca5eum3r1ygjxuxE11PeDD4o+gvqlLNGwT0jrfjOYiPT+MWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlUXHcJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8794D606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 13:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlUXHcJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B581F000C1;
	Wed,  2 Dec 2026 13:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216544;
	bh=Cc7dv4csOOtBYqRzO8uH73NJuUeNvJw6zaXs7G2+mGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlUXHcJdsNyq6aBmDILtwh9ixnFLy5564agQGrIZbh7pe1fg6ThQJNn9iQ+s6X4cI
	 44pUV/JhmWYX650WpI4CvNQiLqi3qLy1FB3Sz7dtTobQ1RTWTmm3RI3Tchx6K0zhyx
	 uEFR+wWOYYd26RMw8bMLEFcUdScM6lp9JUK7f/Vvv56FaaJmtbTM1xltRWy8Jm6OJT
	 SoGeWF4hoTfQg4oF6f9lBUJlcd6X5RaCJd2XqJ2Z9KYNJkGl3dWcgaAnNqzR2mLESr
	 io77obPtlH0m9XQra+P2GFFTg0YkoQ3F4X1jXiPhRmBjb4KZa2Eu//3jayKyRkRwTj
	 Io1bK+NeMg/bw==
Message-ID: <sashiko-outbox-245836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1796215022.git.metze@samba.org>
References: <cover.1796215022.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:02:23 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("RDMA/cm: add ib_cm_reject_pending_connect()"): 1 potential
  issue (1 High)
- Patch 3 ("RDMA/cma: reject a pending IB/RoCE connect in rdma_d..."): 4
  potential issues (1 High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796215022.gi=
t.metze@samba.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920721;
	b=Osk/FzQjWou5igLcBqdmjhEkoXkUHfMkkmcBPPyAED50umAGEK/FS0ZxLoyA0vSCZsZb
	 FC4fPHw0mSa8hY630LU8Q+MWBs0qHWHu+cVaxvFbzLWjrZlMUCDyHSW4IefhRQalvJMCS
	 hMifnOxzCw1/e61KqVmNp8WtHL3nmj2i4lIPjuIoI+Flt8yZ1mZJZFCrop7o6yt7hzk5G
	 tseC/p5wo9msdwtwg/Q0LJ1md78Gp6XFf+anCJ31cR4NfeMxfvKz/2AZ8f/dcxh6a72YU
	 pfgazpgKE4nHomRw77crDt6DWmfITiGrYeiXpxs/Yh1dVszNy1uNBfvtieZyg6iuNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i9kP/XAXdDpgX0/AVtCySDwlbqUCsuqtH3aIzYc0l/g=;
	b=5sgUVam6cWVnqOKSOZS9VhByRZi5urCHXopK8ChSDhL4IqaSrcpX51VNUJ0wxdpZuzRx
	 NSZnDHmrljc1rez4xEhUcdwtE4I74yUfqEsuMq03l1X47rMF6QTnFmyOIXK1S4UPGSudW
	 b9cDPpMxbN57hfZ8UF0RDjwKzyAHySFalwSoNUWMRI0BZMlp+lnxRjxv0ZMsVrF+Ly5pY
	 D2/xU3CbWthoR2MxkcyHP2iy+LtNdZ+8JM8O008300xHDIwjDSdbyW3y3IccngBdwVfex
	 RjwDkbq1jll6MXZZOkNfSi7aMiJgDmweVpajrWEsXK6/Llq2z/A8L+IOameGZb6KSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBtbzKRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F1F606A33C
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 06:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBtbzKRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D061F000D9;
	Tue, 22 Dec 2026 06:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920721;
	bh=i9kP/XAXdDpgX0/AVtCySDwlbqUCsuqtH3aIzYc0l/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBtbzKRkh0RY2EZsuA2yPfObVsrrZOqB7bnVUj4kzwwlH7lz5vSLk5i3slUaQWfU0
	 KSWRqqXbPNppGsboJXpZLZZzGqdAjPFZUnG0juOq3Kw3yYCP0mTZpk4VxX+5v9XO83
	 hI36nV9VNuUR7pCuqU00F3kSD17j4E5sIzr7WVXOdsjBAQui0qxxff786OVQic03iH
	 NrWDDXmMvXmPZfywCVTCCRrzOACPs2uT87IFYOZwt1UTc6JdFSM5TIGwgtaT/SUxMH
	 jEqKUz6DFtJMSdE73kyPrhHjusjndddJsavw0jUkArUbnywWlsO4Lh2AaSKI5b9+Dq
	 3cwl0pcIBDVzg==
Message-ID: <sashiko-outbox-283856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next] RDMA/erdma: Request only the used PCI BARs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Xu" <chengyou@linux.alibaba.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261222061517.8246-1-chengyou@linux.alibaba.com>
References: <20261222061517.8246-1-chengyou@linux.alibaba.com>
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
Date: Tue, 22 Dec 2026 06:25:20 +0000

> The driver uses only BAR0 and BAR2. Request just these regions instead
> of every memory BAR exposed by the device.
>=20
> The exact BAR-mask check is unnecessary for supported devices. It can
> leave regions reserved when a request succeeds but the check fails.
> Remove the check to eliminate that error path.
>=20
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.=
com
> Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222061517.8246=
-1-chengyou@linux.alibaba.com?part=3D1

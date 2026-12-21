Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857029;
	b=mYj/5M2JVD/KzcLjw7RkPyXPchnxNl81C0Zu5In+0wZNMprUrTWdRqZEJCnjrR2GDw+q
	 rBnuCwRCJI+3NjBr3WkUk24szgAsn0TYz0uymX+TFitv8MkaMb0aPeHq0iLVPkyWQeXHK
	 cgfpbW7Kc/6OtSVRqdEpQIbJSi7m/e0xTtXo5QR7TWuOAf7V6Ukjd3kbGONTJsEjszay0
	 Z5ALcv7/kfaZjbMFuMPh+J84wzZo2YhZi2zgMA9CUPnHRlbmixoO1kR+mV7DwJluAHUHN
	 SoarNf87B8h+JzUPUGNxSF/UCCmp1f3l56I5Sz8X0Cb3QBN4ricoHtKh8b5L2vCTTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=45ZiKuI46OhXbswI21v8/ZdVyExdHMuIvaJ4449oHwc=;
	b=KGrtNl2DH2PODrJyRO9c7VOb3FuX9dWN2vYY7it+iejZOv1ibnXiyfpwgdqoYzWeYTKC
	 iuYUyS7883TqvvZrCQuQqSgQXxYsZUVePB00Tz7vjwoXpI9UrvSYpIiuYoEvZAxVJpU5F
	 Wsqhy7j8pmHsdyfgyz0lsQomVL6P751c+h1c8x3jbVBfA8SaKWmQpxeM8C68jhISHP51+
	 UsoXjU/hgDu97BCzScBqInNaHQP5ut8HULNhKwM3Eh1Ady8ra8bqkf/McvW9LaEW/TNTm
	 Y7vbAcC80oDUN+Gt7kNqtrnhtLvlyNeJDTI+0vaNP/NbEeW1ovoizT94bThSQS952JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gp2Evor+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38EF606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 12:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gp2Evor+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604CC1F000D9;
	Mon, 21 Dec 2026 12:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857028;
	bh=45ZiKuI46OhXbswI21v8/ZdVyExdHMuIvaJ4449oHwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gp2Evor+0mHUAIRIymX45YqSZOfTrFXe+ipOLLEzOEP/Ujm2Zz0nTdepCx1ZYccKL
	 6iBzrWS5vRwaX9ZZXBhXVApG+HH0cjh7MqjG77H7abvOF5+JFMBcUE/tqpJ5HM1EVz
	 bjB5dRiiDVWCoVDj0HNQBOz/5DSD/5/H4qeLwVcFnffvyNXLqJquc1Hv2yAzebr4qI
	 3i0PHuA7eWhp3r2KUhHyS1C4Jy1y+rIKNtQnLFE8WIb1lLBN0WFQxK2MwfxRtUll9S
	 JV3dn9mTKxU6o/6FEJRjosSCjXyxYbsQYmVVopt1xogdgpciXy2nqeyLttsfm6hnWg
	 SNAvS1fHNGcoQ==
Message-ID: <sashiko-outbox-281639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v7 0/5] RDMA/ionic: Accept CQ, SQ, and RQ rings as
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
References: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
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
Date: Mon, 21 Dec 2026 12:43:47 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 5: no issues found.
- Patch 2 ("RDMA/ionic: Use ib_umem_find_best_pgoff() for user r..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("RDMA/ionic: Accept CQ ring buffers as ioctl umem att..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221122750.2050=
493-1-abhijit.gangurde@amd.com

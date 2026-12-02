Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215415;
	b=d5s/ScBOSQz27zI8WN7go1uXONwbZwgAPCrNGYEBRBdE3D6jZC7eO4JO+w4sgMKRUHK3
	 h839S6Cs+GjiHKPfoLPWXI0Tc7DFYJnPpLzOB+DjJ05EGt7J6M7lDwQ8DP/kVCZgqQ7/P
	 0/M5unN2VUFQBK7AuDITx5m1baOJMnXXO/79MzPMQClUd63oBNUXz4sC2TRjNeJ+TFzSG
	 xsM4ys1yoj7A7RxAERV10N639Aquh6wZ7uk0/h61WwPL2AiIXmqK0VwzYyDfbV781hXCH
	 1XepwJPa5K+O5s60hsKrTpGknHDkAgcyw/E+sEqQqSp+OeJ4aXWEuJpM9SMYUQN3zCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C1sqo1CmoCXajvodBzGFO3pZtNeJXG+Rk1jb0E+q5U0=;
	b=cqPzkhVI6vfcy91b1k9r5DczjmbFaIb8oVFU0htys1T4eP/CubxslFKVt1y8r7dLuzQY
	 iKqfZCWbs5gRDoyIYLOwdKcPU9J04Dxc8DphN1XFBl1zqKxEtGpERGL+ACWDSigCJbMso
	 ybxIU4FzfDfMvKie/WSrLqK+aePfc/ftHkF8sYfZK43hpcWKDsvTtvGTguZfRHmuxEc6w
	 9DA1lph6xORPEWo3odZ98K7XBDR/7V8eJ04ZYBd//4SWgeoVbiexMcrvEjlJYwMaTNZME
	 Mjt0U3GlwmB1tUFsQTse1vssfpZZcBVPjpNcvCe25PQWQnSjNGxbeHOCNLXp8Zg+GZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c1NFF/eq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8225606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 12:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1NFF/eq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966741F00893;
	Wed,  2 Dec 2026 12:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215415;
	bh=C1sqo1CmoCXajvodBzGFO3pZtNeJXG+Rk1jb0E+q5U0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c1NFF/eqn56g04yzeNRCWEakKa4CDQbFrCq3EEiCEErNau/ZZt/lfsTxB1JJNNe+T
	 V5pD8igrBBGEtmJf6LfVl58d33QRjJ2+f7LwD+2paDQd2TLT1Zr3NQx9Ku0e1UU58W
	 iJZybM9vIjpCk7ZvMtaZ7Eg5gUwn7QZaw6Zp3eDiX/y0yFVToQwy38nIjhqmB2SiEl
	 2MrtSHYfevg/6v5PTw9q6FcasObWdIce0thSanJ4dNzibctbVFGiHZJAFBHdWliM59
	 TNo627jDg/ukouYLf/l6mB4wSSkXXf0PhtlBJo/I3iMA3cMjVS3iUVxD+a0fvnbhVd
	 20PWtNx1FAnwA==
Message-ID: <sashiko-outbox-245742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net: Const qualify {ucma,iwcm}_ctl_table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joel Granados" <joel.granados@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202-master-v1-1-2b721acc04fc@kernel.org>
References: <20261202-master-v1-1-2b721acc04fc@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:43:35 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Const qualify {ucma,iwcm}_ctl_table arrays. Commit ef6cb145e216 ("net:
> enforce net sysctl registration") allows the ctl_table array to be
> const. This is part of the bigger effort to const qualify the ctl_table
> arrays that started with commit 1751f872cc97f ("treewide: const qualify
> ctl_tables where applicable").
>=20
> Const qualifying {ucma,iwcm}_ctl_tables avoids unwanted modification
> of ctl_table entries as everything resides in .rodata.
>=20
> Signed-off-by: Joel Granados <joel.granados@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-master-v1-=
1-2b721acc04fc@kernel.org?part=3D1

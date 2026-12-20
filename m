Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769770;
	b=RBuICKN6vNild6X5PwcdJ0XER63bM2S6kOSXiWVHkfiXUSX9d7dS1PD5J3AfYfvN4aX4
	 +acNc38y9IClZSpvHHfIZMslfDNypR73l7mJA5/Euxy3c5Sv0gt25NGAEeWh04VInrUc1
	 iis+7BZ7dQ2r7J3KtkaaOW6D6Y8JaMLbsaxqGoaUhzhVmI5vvnMqV4qvkOAt1olLdpJ1l
	 HYYJFHj39XJDYPW+07d8TDfVFKkSimud+o2nb1pgLoh53onc7AEDFVp7GkIeBCQdHCDib
	 t3CK6SgmGdsAAYjHW/UiET5gBxHy33WrsUExRPNelty0RxO7rrlelU1tQTw5vKBvhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bxVMOKml5YV6YDt6iBcbN37TJxte6Uhw7kL+XqxvXWA=;
	b=WG4ioRhTgOVLCNnnEb5B3ALQ0jTwCOc3O6jhGODJyz/o64bg8I5GNBpnqF8E7BrTfxvJ
	 eLtY5CqrJJHpMFox6Hx8WRdvZTitZNaSyK6y8ydE3K2I/mHXkkM1Cf7QdA9iR7lE2qe0Y
	 +lYv8i7Td62YYx8QgqIp+8WtKZQPzS3S2jsOb/6yBSqmI4iSUNCliIlwgtAR1K5JRuMdG
	 holmiC6uPTxYcAQLHaQy94iFf9PTn3QlW/OdJmiHRj0ARNGRv7nuEY/1u+hMQp63wE+xA
	 x3T2/j3G1wShyNVbfeHuw5LjLJtGLEVjVhTDryurMULjQJv8DYEjhA9ay8Kw03bHzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H746MtPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8F6606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 12:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H746MtPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D62C1F000D9;
	Sun, 20 Dec 2026 12:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797769770;
	bh=bxVMOKml5YV6YDt6iBcbN37TJxte6Uhw7kL+XqxvXWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H746MtPO1lhTCYk4pgS7Zz+Weg2RdSOelwpWaEHK5+L9Jj81KFlcbou8ubyEAj5uc
	 FCrn98A8PbZLwq83e2Mmq6PO7l5+wuSKzpnlBoHU6CKWh9LvJy/O3mXS+JOsjeeT5D
	 LaNlrei/ft/EqCzx7tWQU+CL4B+WPrnKWkbApkkdZV+7X4vFTm0fBtSR8th9gp5aym
	 FFOmOFXQoToxnHloXFJlcPOrxy96iZ2fWpQNTeyCh8HSnS2yWoqy3LDQ5mnjlUUta8
	 ZRLR1hZgXXipFqxhhjEBQPQf9Pm0Ij7WV4IjwopQt6UiicbB+ulCHcTw3CvLvDXcha
	 lf0WZ2tVrunZQ==
Message-ID: <sashiko-outbox-280340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261220122132.4030-1-davemadmaxxx@gmail.com>
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 12:29:29 +0000

> In erdma_probe_dev(), pci_request_selected_regions() is called before
> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected_regio=
ns()
> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the function jump=
s to
> err_ib_device_release, bypassing pci_release_selected_regions() and
> leaking the requested PCI memory regions.
>=20
> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_region=
s().
>=20
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220122132.4030=
-1-davemadmaxxx@gmail.com?part=3D1

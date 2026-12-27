Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384218;
	b=IwqGvmhsuCyfqCff0e2FsYvDxFTW7Lpwxy1aDd1tfUeuWXyc1K6NCoeHLxErQerXz5TK
	 d2VHoTkABocP6E0IHTcibM1WjB1kuvvbFd4usycSdZoZNZ63KQC2Nkf1fVLKrSHwIaB8N
	 YPlodH+8yok+LjF6vH6DQUa6jzj6y8BuUwuWoesYg2dRD9v4SU63yzAYbB3gIL5V7Ddqt
	 IUQoi+oMWuQujlWvb5Ysso1+66bCOD40JnXhCPMyB7G8iymTqxcZJ5i1cgYlT4MoFJCjL
	 1TG5G4fGpy5eA/IQpoPanv00EwitW5SAALw+yVTDP7YGoVwFF0HyhQg8UMmhxizrG/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CSYlPorBaRSknbCXR1YDyaUbpyq1PygnFuMUdLtLujU=;
	b=f/zrbAePZJxGRxfbz0QIrXKYLUbQS+pMSjBzFo3uc0giNLb1kUUaeMSibO25qxjCQJ/i
	 zDIaqp7kwZavWwmKeAWAh0wl6fzWY1UbhD9KCv1OIE5fgUMzTsJMw6iRurBTHqipr29pm
	 1YTAPg/cQNlYCqA6Vxm12AOKR1pJLSQg9QevVaSD2lvyNAIBwiDu9dC8IzT8l0FbdNIam
	 rF1kRrKcippLlZvqy8aRNsYw2EjOQ7gnmB8Ad8Pl1tSl8QgzWb8qQ57ntxJyp2honEKgy
	 qMb0BpYAprKM+Lh8ZQPKGp4Ho8VEkRXIVLgQke9pkTKLpwxzgfWNE0jECvwB0lnMO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nn2iJ7ot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E86E606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 15:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nn2iJ7ot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1279E1F000D9;
	Sun, 27 Dec 2026 15:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384218;
	bh=CSYlPorBaRSknbCXR1YDyaUbpyq1PygnFuMUdLtLujU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nn2iJ7otsJr1Ddz+pmrTz79rAouRekKInc3CrIRYxMLKbmKiDVAjqjYUcshqtTqKI
	 XOYEXRPVccnr8q+P+IaXoXCUl+KfpcPKunG0vO0kpyIxheZiQv/ZJwjuEz7LvOFIUS
	 Y4JCBPTqgWXVlAdhRqptusaqTgHYDGyZeE4MO+XG6BrSzIljZa4kah8JONJh7B2Qmp
	 sEvIRR/eSX2Bf3IAQOD7exwRgmlmpLVVKCIHCM7P7vbhjpbyGxMRJhPn9iCW+pNBYh
	 GitW/X6/G8ykaKnMcB07QFmIT5nBMDBkQU4ehBz1cP4LTJwiHpvjtSOp2vlpDWOaj4
	 52uB7/SoNZXXw==
Message-ID: <sashiko-outbox-289632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 0/2] net: annotate data-races around dev->flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eren Chou" <manbing3@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227145811.1464203-1-manbing3@gmail.com>
References: <20261227145811.1464203-1-manbing3@gmail.com>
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
Date: Sun, 27 Dec 2026 15:10:17 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145811.1464=
203-1-manbing3@gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198344;
	b=lgSldLkhua6Yob8/Ml0x9bq0buvB1C3c/hd/mm9dHVaT5ueE9YwOejYGbvbdX8yYcY5w
	 2kj9wZCPdUFPRrUBfWyhs7hrMCC+Inv3x09BTkje4dZ2bx6r3Fsqercq9XYOp1eU1VBtt
	 vzg66MbA/UMzEK7MFkVHbIoLz2SafaWtLP0fXTgdl3yt9K+NZYhRCpvGXwOW5D7uG3o0F
	 41utJC38IG6K7nfdAgUhLtnUPcXadWqoC9J5h1WWVq6BZTNBUPHywZDkdtQeAdRsNbDkh
	 RIrvV1an+b/CBO1O0Pj0TuCIESA17HMYSuifqy0XPN3/XsLC6vkgLfMNtM8/xCssakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HKwzGLfVXqAm02Z26wn+QjZXfxOoUGYn5+2lRQkUG3s=;
	b=ywIgLVWC8q+haypHx4Vu4TXKefShzzdOdjiUWyXc+tIOP2s3scYIO8smgwB+vGzxqaZJ
	 x7OQEUoRvuXXPRfXJe9kD+5bcfh0ksetpprM8xxXR6S4l/RGBEAgYFCEBOmZaKVSLsnS+
	 xOQgBqoEcBpDKZ/49kU8vOT8jLX0hf9AsmsXcwkeQo/I59sNNyfrmnnQUQx6EKghlIljR
	 OFLUIjrNtkNVGy/VqecMZ7cQSw6QH0YTwVha+xUZo67Y5nnwYQeBKCBhJ9b0WcT71kC0m
	 A6jkACwiwz0qa9BXEbVHKzcZKuKgtQ39+AZgYSxZojJY3U8sz0Ws2ndA6mrdom5Nl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejH3QJTz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB09606A331;
	Wed,  2 Dec 2026 07:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejH3QJTz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D721F00924;
	Wed,  2 Dec 2026 07:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796198344;
	bh=HKwzGLfVXqAm02Z26wn+QjZXfxOoUGYn5+2lRQkUG3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ejH3QJTzBdWMb1ocWxUac0SggD/f3fs7R0pQbHbQ+viIdiBvA/O0OG40eKEZeENn1
	 BgBpgLEfqk0IQqG1pQ86XNPVe9ghxNoIqp11NzW19cPkSkfltebAvPtTb3Y+E40Duq
	 xy5weu8Cpi6QLFetpWxEhkCQnb4Z9ppNY42LpSO4aUMInQD9KTDoVDZiGwLkkOdXgQ
	 roI9OK2RaLG5ib13DYuVzfP//Qf7dVO2EXJXWD8VwrMSph3oR1pA7MVxN8ae0Ml/EY
	 9D+UuMborM7GaxlyboEkGsBevVIzSunNStuNf5ZHt2DljN7kiVYQpmualwg8m1cGpI
	 c5r3gj+tMFY0g==
Message-ID: <sashiko-outbox-245106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 0/3] net/smc: fix clcsock lifetime vs
 asynchronous paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
References: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:59:03 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("net/smc: keep clcsock until socket release"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201075815.2159=
547-1-mjambigi@linux.ibm.com

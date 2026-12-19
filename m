Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685672;
	b=sdlB85MQCE+innrFyuvLGTme78EZJttBJ5qzWzABjCs8SzxIVSOGo4MVR2aomP45BmGv
	 CXPv43QPF2yDWpR7e134rJubUf6NfXu0U8y84yT8HbBwXTsDnx4mUyLK7dBVEILk6vMLY
	 xjNvEZVaLmZ6TZPmdwPuV3UgGirvdNK3hYL49t3WcHFZsa0axLX87Jthtvnxvo1rZjrk5
	 iKZkSXE0t7ssew9UKdjom3h6murv+VFbr4f7Y3zunHhAM46/p2OesbmAE56Q7rq7RUxLH
	 UZ7I9so+ueNZLQiZLjz7ABkkPcMl1rWHEhhsSRqN4V+aM+Sbd/r+TT5ZR1z8nSIeCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=;
	b=oNHaOm3DSaQfkcU12Jm1fjjbtiBTjLmARA6XNgODOPsLclL+l9INKQbPnn7jCT7K0XAg
	 T6Sw9ztkZ/F7me0W8ghilajYHd8f65RMNRAvBqAW3TUSHkj70KilAo/AWcX87ruPyKm+D
	 pbFNLIO/+TlUJatf12Ua2s9wJaidBTVwzxfnTlNbY0jR0Ki77SdVD+D66EqFrlfbYwCSS
	 P/stnojiVjWIxlmf/75fFeWaK4e5CJMw/rkf4cNzZbU2eATqlKNJqVvvPW9pEUvodMIFu
	 NYXHMtWW1epdr5iA/fcjLfs32f1/ZeAU6+3y9DFZFVabrw7DGbtAEj4lRIE+9w50eJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJb7e0gD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC83606A32F;
	Sat, 19 Dec 2026 13:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJb7e0gD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951541F000D9;
	Sat, 19 Dec 2026 13:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685672;
	bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJb7e0gDxgNIHXLoiWTOiYHyQci53iUsfD2jgWLUtHPD4MwsRY0Vd/hTkAlJgpFcQ
	 DQvX7CH328THywj2C/zuu6xQNNlSO1CJTmPxx4cxCJCvnGw8jJlcvdYqMFz/6wz8Um
	 4vMeil8rb2YglpnYBCxEmlzqX2YVE4z5FEEEWzVJ8YtZdCxfdikkwLZis0PyfmH8PV
	 h5rh0UUTTf0Kke6ju4nPjF4Zpb+2KlP7tLlV2aRAzXaqxjkewQoHdKHCdXoKnDTpv1
	 B+gVHO4Ffz58OOgfzKPoA/pYUD04v/zygQZ01f/t1YlgiAYi7LuK8fB7BwwkCXd269
	 JWZIyjODw+0SQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 46/83] splice: don't fault with the pipe locked in vmsplice_to_user()
Date: Sat, 19 Dec 2026 14:07:42 +0100
Message-ID: <20261219-hauskatze-backpulver-enthielt-e9ab86be1275@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278581@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org> <sashiko-outbox-278581@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=432; i=brauner@kernel.org; h=from:subject:message-id; bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoGfjR1dWMm3k/00AcsaiqeB2KU2Lcg7zHYo/ z7AncWctD+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBnwAKCRCOsFbVPuyx LTTLD/9bzjvI0ZK2Df/tUM5SdzkpjxmGdf9bjS1o10nY/IN2Qn4G4isUgnnmIMnD3/p+LHjgE6d ukntZ6kjwtU2ik1URzDYW3kUhtpc2WgMypdn8kSJvt8sHiCBNVxUjQwLEPr7pO3iLjzyazZuCN/ zx78nrCqy8BiwfncKZvEqSAOBl6WJFDNv7a6pIx1rLK1GorY5Nz/cdaUCRb1KuSL24QmpVk1x8r 8hI3nJIpA9S2WR182PZPvOz0F7llvR7Me5MtZiWzP2/o9HtyA7LnHn6KESlN1Y1xYKAko0148Pq cV/W+IggMJMVm+sRk3uiepDjzBP/Vk/ERWXQrvK68/7Yo2/I0eMySn9hTcXkjotSLBrgTbBIigV hkgQ/w4mlBgjAi/8xR5/ZGENN3oKhpWr6B//nrZo+rtgUmIeL0c/sy5Ikb5lr50baPGM1WZ3F31 yMiK2c44Y/aOkHR7vXGEQVCQDynEbjeayU8+hOkb7NS9u4+MBLrk2KiGfJ6lcC+o+/EUvMdPgle JJdB05Tp2fcldCRFYZt3B7NdqqyvfUq579/vhxbNL4m53TixSoe/1bltscCAV8W/ufz/EQgy+xW IC6pt5CITQAf1Vjk44s67fhH6pYbSykcrO7jWw3DXZ2P3Ezc7csR9iiXJhP9WO4yk1G8lXZJ7Ud ZfpxmOQMAko
 VN6g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:51:28PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this call splice_unlock(pipe, sd) instead of calling
> pipe_wake_writers() directly?

Yes, I'll use splice_unlock() there.

> [Severity: Low]
> Does latching unlocked = true defeat batching for O_DIRECT pipes?

That needs vmsplice() on an O_DIRECT pipe and memory that faults. I
don't think that's worth caring about.

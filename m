Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685372;
	b=GsW3hc7pVzBH5gCiGcKFFwVqnBq6KwP7axfeygHYPVk166FiXT7M+jwtDQFbFN32KHL5
	 H8ULZfbHkAxefIyVTtU6ZlGSyKYA8LAeOQ+f+Dvm1tNYSc+LwUYEAub3mr3iB4h1v+WXU
	 dNsOdGpqOTgOSTWbcBGFKVVL3nuiw9TpfoU9Yk3Yhyxw4Y+ciIzgf1lDnGnnqdeW5LutV
	 0NQJ1GXZrZKzHuJHHME85rDfx0PXvOlhJBGYexTOe4i1SZITdFoveGFBsTdpcpt5dzHat
	 8kI2qm5vrjMAmOUm6smc/o+JrywH0vbNdQa8i9YgEJEKjEmVSl1B2g+/ZB0xX09Cs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=;
	b=41HN7lAg+gm2bEkR8teen9c9WdiivaYFV7MA55/3sLUv+H6iBwucLuMZrabMqkcDisbi
	 OQQ8SC98WYxm35KgEs4XxUZNr9sNQzv/BbyrQXw07QSNWRNehUZNlR/DcU12dgiCPR0Tc
	 ryy2ZpdIOZPVsPaJXJ00ZXZSGTRx5YScTl6QDjbCZV17uXbWY5ZEOeqdXmzPVrUN9YHeo
	 Grl14CtKA8P7kvaFZBK61GvlwwGKojw9oNZq5xD6rWnjmwiBMvSEvIdjqd6FrsgFVvPLI
	 gaEYx8Jc2lbEEx/95ZtBHFqRVj+DyTBMpTvBzoZpXrgplCz5W14xYatjNy+9ZhhzwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmNwEeJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06478606A32F;
	Sat, 19 Dec 2026 13:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmNwEeJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95EEE1F000D9;
	Sat, 19 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685371;
	bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KmNwEeJJ23TD6Hb+2RKUsd1T2OPrU78ajqiDGcSrQcTNJ2qqqai7pG64wUePPh9hH
	 2wlplM1vvaBy6HgFCJU67hSFU50MfE4gTMLbqBSFK4clALgzgTR7xlctts692V1qBQ
	 eqZ1OtPJ5uoYZ2Vbo5eEe6wtfoZdkkemXHdqK2nnbnbhCuF9IhyaX0ZbHqEf0iUuRZ
	 hBdlfGIk0osTZrJ807192RZwDPD+uthrC3hoER/sEoPaQ5MaWYZZdTU0ApMim7fb6u
	 GdrHdRJGFdB6ZRgj6EHpkPYJGdLn9K3Vn7TkWIb+BvsoUPe+g6R7oFMZ+zM3R1kP7X
	 7y00DXy6jOF5w==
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
Subject: Re: [PATCH RFC 29/83] pipe: tell tasks that ran out of space when a reservation ends
Date: Sat, 19 Dec 2026 14:02:42 +0100
Message-ID: <20261219-dystopie-heften-projizieren-998a479c0b4e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278574@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org> <sashiko-outbox-278574@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=824; i=brauner@kernel.org; h=from:subject:message-id; bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBz8rI/SLHIvC5M2Mvdi+yfHZzGp+BVI46g/ VjF57zKm7mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAcwAKCRCOsFbVPuyx LSyKEACY7U/mMy1bKXpbNOAksupU05cdeeQfA7yX0ivmNr60rOe3xh7PrtOVv5KVMyLExUxnCYL I2sJapp+x9nKZZtv0vSrgYzhAeGU9sTKB17wuSToxfRWw3hz0uLjqK/NomlyeEwpJ7HOgczaCR+ w8BQZvlIxsslkCmwiOv/1fqEJLmSBWgSAss1dIPGtxBabpCAUesSpUrAsg+I/KPqGhrcpnF/MT0 jLlcd+j1mgrTU9HcVfny1OME78i4elIDYyli8lj7D53n2KEagz7I7+CrweJmW3oXjjwgPOH9NId 7us0MWyaLYD1B2kNVX1ycZyHmUZGBfE4Ee6OBEsxE3NFFMUeBEMKUxJifCKoo+VUtE9P8LjF6L1 xFI9tbzoDmep8aSPbsLz4GHUCSxNi7MNfOLmR/07pFvU2Nu6BbouVSFa/VR09ddD9COvDFUP7rt 8n1Pj472R3SgJijb/x+Xj9H0SVNsK5HYtzabZ6WvcF+yK5zRW5EgFnU0SfNgPUXggyvo1TcuZ3R HOt5BR5/C0E6CnjrvTcY2xja0ZlzsCkEotg3oX+WBmsMKxmMFggYKKPuH6/8XY727rAc2ZWgM8z F7uW5Ox59aYDdsxD737+IBF3O5+uJocjOAQChamhQhmhQAa+AvhrZD3p1ItTaOTgAz/paguPi1D fCwXsq/zuhl
 FZdw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:47:31PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should pipe_set_nospace() check whether the needed bits are already set
> before issuing atomic set_bit() operations?

Every caller has just found no space in the pipe. I don't think the
extra atomic matters there.

> [Severity: Medium]
> Does anon_pipe_write() also need pipe_set_nospace() in the
> signal_pending(current) branch right below this when ret > 0?

Yes, will fix.

> [Severity: Low]
> Can pipe_poll_writable() observe a transient, unadjusted pipe->max_usage
> from pipe_resize_ring()?

Same as for 28/83.

> [Severity: Low]
> Should the nonblock path in pipe_shrink_wait() also check
> nr_slots >= pipe_buf_usage(pipe)?

That's one wakeup at most and it only comes when the pipe has space.

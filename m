Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685322;
	b=Km3AGAxSAZlvXa4TKv0WN2UB3CoTXhIc8rHt8yFxhOPoCLrEXO43oYwhT7hAwRAxq7vR
	 gygEWr8y881JaP9KOwfZZ1Knpi9XBaiWXVY1ZropJu3buc5CbpHoRCSiOdlBI4sG8H61F
	 UnZfOBpwYmZfPvDor3np/Y9Kk2yNGFlickLXHmRiw4UlHc44bBSRb5m7J9GM7lv0TVIa5
	 HxYxTxopppoo/qy02r9zLFZ3VsX5u8uJKoMjWfEHzDUKPpd5QGOGKGMNM4ucaAHpzsvyU
	 vjYZDWQViEtCnv6px3CHl+xWgvy+VvLNTTSMbp7V+a6fDpExaEVbrnKixQwbEI55CJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=;
	b=PUNBoLIjTbID5OqazJXpEer7WzwTFGXie9hohg1u5GbzGROyoO22EC9P+V8FLae/4BRM
	 V4ICceEOpCOk+xQPgC8VZD5OY1uoGEKnkEc2oOufeVqnL+VnngEqdawNxnhPI4ODZhcdm
	 S46UJwya1b+YR9TR3J8MZ9LxBzDxkGllSfydnmPEwoNtKNPapeCVwhw1Zr142rm6tOaM+
	 glkd30jVUp8TUUhJim4bU0BX2vXmDAa/BC/S7E9XFkRVUlShRq4mPlL9KJr74/PXewKo2
	 R85A3KvquA88QDeOYsAU1MqadjzMeLc7FDozrLNYaqIbjjix153DYI4AjM/VMJc2ZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpwvppIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895CB606A32F;
	Sat, 19 Dec 2026 13:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpwvppIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AB01F000D9;
	Sat, 19 Dec 2026 13:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685322;
	bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QpwvppIxsmBynyttuc10blmxIeEo9+47nLQWhJgWuMb6X/3+ExnRTGP0EHDumZK9Y
	 9VZjFmg403zSxepGZagY8BSRPk9dLjYfcRT6OCrRiYJyelCTo1By5WdZ/33h+Ryr+k
	 /rVMn3xPZuoKD8fDc0AJhT1g9teEGBOv9iNqcnxOd2ck09KOzQgOppb41Rua5R9vz+
	 6rWv2bpeaKVKCY7zSSBFTf1ukcQpjruTtHypfLIA5kcuhGnsFdD3daWq/741BJPKML
	 dUton0Q/OAHq7DGttxTmxtGOY0sFZV3Yhh0B6KRenh5EwVMMz0gLy7nCYxEMERk1Sm
	 69eucd3V/8YZQ==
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
Subject: Re: [PATCH RFC 14/83] pipe: top up the page pool when a write has waited for space
Date: Sat, 19 Dec 2026 14:01:52 +0100
Message-ID: <20261219-sogwirkung-dickdarm-laute-03b33e06b10e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278547@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org> <sashiko-outbox-278547@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=344; i=brauner@kernel.org; h=from:subject:message-id; bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBBHiv5h9vOFQ0cQgQWWtdTIQJhYFqNz/zCh iTyhlmUsHiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAQQAKCRCOsFbVPuyx LWoEEADN4XO9RVUxEV0AWkCvP6IkShU1hqqOWcPtJo4DoVxmnGDWwHk781RHL7lTD72UQ8MPAJq nlqaRStqmPX5cFu8NnoNaGjuNdKiNu97grgZwz+qfP7E8Dr19GQRDMAnOoV6FQ5yElnBNwVwc6l hLgicmAoAno3MAvVmudVgJ2AnHCZed4jNUOJd0zPQHpJuBtm0bNfa7sQSrU8F3KJQmnZyMVoPTW fa1mCkdGs1PL3omyxo7/qvGR4qIPjrTXApJHpmgpoQwS7EBetQK9Eusx+h54bcSkGFzRz8beQwS c/OoCIz9sxNrCzPmSZRW3QCcKNtnRnyAbYQPWzMupVnD49aHMlbUJ5jVVB1TSX4afNoKrQZRmUr LVL1jlYSLZqTIE9/a6YKqsW425NwoXxMuGmpCNmiasTDf+VKV94ILEcot8xmxbTkteVzxdVAAei DeA9PWFRFUU6NP19Gbb603xULbQATGfZ2QQsFf/FbPD15ej4uKVf34GJ/APWmZu2e9aZ7CMEPUK bGwW6jO+0uJenWparZn6tMmxKnW7Fv4lvL08ShbKj3ggoWWt2UhchMhE443j67PHyl8vap1CCg4 uN8MEFzLKqV9jMoqhV0SuiSEA//Nzztd2gcVgDd+7jVmOs5Rq32stl1BHmRBDaZIF/YBXD1zLlB LUF3Lk87pRQ
 BTAg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:39:34PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should anon_pipe_write() skip anon_pipe_prefill_and_lock() when the wait
> wakes due to a signal or a closed reader?

The pages go into the pool and nothing leaks. I don't think a signal or
the last reader going away is worth a special case.

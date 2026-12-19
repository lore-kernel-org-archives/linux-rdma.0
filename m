Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684920;
	b=4F00YcAu/xqtd7NArwHV9Tu7rkGT6pMV6+46NamK8TfzobY6noTbrV95yUfVsbJGbvKK
	 RWwd9i/a4JjquAZ2FQXjSFsSQep3BhLxDBQ9T0lQiCqAB75V6VlzqE9ExsGptpK7ae8AK
	 Mskuuot+rvACm+KASxcqxGjyYAMnYnduKMfFcw19P0kjiYkxa0PKxWdL+LiUfzkFDT9Zi
	 2iIxQTM0t2O1zsKk+KPZBRATsJMxgZ+erTbxSjXGECUFEisMysCe5CHdiwxThCTp2PX2O
	 41iV/Qi0paRQVq+6GngHcQqGKUckFNzxhrHIFqCPA6ZfiQkt5XyQBkq6XH6uOQS+89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=;
	b=N01GiD56SpHJQ8wVqQTuyrx8EmL0xcOfL1JXlauO/UqrlSWKnMtaPzSxjQx1sgXhba3p
	 6CPNjgy7nbc6E1T4rZe93mL3iZOJphuBdUqPJXAfFCw/ev0xzrlZHFEqs45G25nRdxN8E
	 zxKxc7dqlfkzSJT2GP4dPHg6jur8iu6TthWgh5P7bc3/B9YCt8ZlblbOyn/CIJz8zD/Vp
	 QnRBTMwPHnjOANth0ZHPOT7g+J1N0hqXZpoi187Gwp+4oK+k9rRe2Kj7q/erNm+D4gFCB
	 zchKDY9BzA+1JpslSP+ESDmkinmRGhOEavQJfXk+UHolYCldtNj5e1iF9h8evKTmqIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI7Dc6+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1AB606A32F;
	Sat, 19 Dec 2026 12:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI7Dc6+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6511F1F000D9;
	Sat, 19 Dec 2026 12:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684919;
	bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OI7Dc6+GnstcxlxAIBRtW2i2y/cIbLFBgoGXovcDijRtpZvkCtrmpAnpZHmNJabfg
	 89/LGf5hRbP6a/Fh1P4TLv1Woo4xv6GRoi6B2LXNQ5r9+OrcLZAsBPEz4aU3G+/Lrd
	 7NnDoglv0qSbzjSn4ThzRhf7l/cObTKqZjP8P+MGbeGN4NIqX8OY71+nqEqloxWljS
	 o5BnMkkNbIqgxZ+vXQYAbfPoPEb0csv4EPCTXB4nIFxIJ42sjGw79pFXOi04MRYFuX
	 q6fRS9G288Vkg9Lb5TNsLhV7Ortv4Z7YbHu4gV491aowTvakP1VRIPl/JjrrndADoI
	 AD0W9TTD8pToQ==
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
Subject: Re: [PATCH RFC 05/83] net/smc: handle spliced data that is released out of order
Date: Sat, 19 Dec 2026 13:55:08 +0100
Message-ID: <20261219-lektion-ungeteilt-kureinrichtung-cdcd9859d6c7@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278560@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org> <sashiko-outbox-278560@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=537; i=brauner@kernel.org; h=from:subject:message-id; bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6uQ6P6hZiKutOLdDD0y7AhISzxuiLpQHj+C lrtGjHWq0uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+rgAKCRCOsFbVPuyx LfAgD/4zBXNNRXly4vzfwBEsWR30K7s9kcpg66VJMxSOYIgOODEvxif99tIdI5BCEa6zfwizjYU cW19raClOluSGL5xvR4XZ+/ZDZtituIylZruPuCeWlBmJ39nxc5M1i4UVBtZ5+lQ80Yt9KgLxiI 4zNxqC8HTTqcsquypecKHMrpDRix20iePwVL0JsLgac6zJ80KZIg6x1mpGQgrb9xCRsKhJErVQS 57fwHU2ZN2nxS8KwpKD5dy6w1PQpalu0Uwnq6yfHbS7rWmLu3Oz94mfCuNiUbw8YfhScjuJEdB8 2GxymXp3kGZ6aLZip2ZKUS0BqPu46VPjDKWA/oC78fyq6+NcKtMf4BNIOxMVemH6h3PWjOy9cEP 7sNXs3ARG7/yXoT9fneiS+fMHgDg/muafLwtXpo2wlap9r2tNoXYkA7pz5msIDQEc3BI6HLSmdP RQ4Av1O2bgmG/9whAq5QUUKdQC6+ityhZ61HD3F/Pi5huhmZVw4RrXdqnUYOFqXXNKPGKfxATED 7qGHqavd66cGMM0VaK7zXrlH0E2wiYALHUZ+y1zmWP2F/2IL7SwnZlAG8b0B4AI6479Gm6KRyys e4QGFkgby48qTJ1yEcDJcW08XjyjbNIEFPeLqe9qUoi2CLZh0ZdADa/lTCkQ/FcHag5KVGUBA9n uaPNViy59y/
 yEWA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:42:52PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Could smc_rx_update_cons() be called once after the loop with the accumulated
> len instead of on every entry?

That's what mainline does for each released buffer. The number of CDC
messages is the same.

> [Severity: High]
> Does leaving released entries uncoalesced on conn->splice_list allow an
> unprivileged user to exhaust uncharged slab memory?

Yes, a released entry needs to be folded into the one before it.
Will fix.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685571;
	b=D9wK8KOFgBH7o92aRORb/9DxKN4Z7FVs6I97jh3KWujRTiuZH9J3cYMTkuWlZuQtQkC3
	 wGOS1sSRWtzdrdkbcEY1rx+I2ykXNXlz7YCpj0B0OZjQDuazo/Yux5ArjSRaZupirKRnO
	 GuojXh4mJ0EhJtbQohm+bgFLPIrOhsPl9LvwkmvlWY4pqx0OX8QoJ26eFhGe/TPLEOcdL
	 SXW8iJc+9xNoQQLhFyDeWIe6dJE33i2cZhXSb1+5/UH8/szctOq3FaXdNwc+unHnOyD+F
	 W87JoFHmI+RWyqdNEzH+opVCBTm5C4E5W9C1vxiaQxxucxwTnH5kYKty4sGXbQfpFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=;
	b=aV9y/QKhkypoVBZ26v93ZjG+S0VSv7bVWt14RGDv4KijO62678x9S5E5OZFwDUE6P55J
	 WJxBVe0b0H38Wk9GWgjpRWLJfThozvP/RA9M8Vx8MvmXf+WarvamahPLY834juJcvsw3i
	 5ju9AzmqAVT53jFTwgEGfQSTjdTukNOq9+T8OwmaVwWTNAlleUavieOHyPA8gkMfsta14
	 ONxKnAbnJkO/8v0bCMhJzv+QeSgU292b8Qp7L2sO3BUiGxRqVdl4C6ly880DB8ZWFWXWP
	 sFKpFkZaoxBJwJs9jkl2+8c4gYAFGgpux7IwG2btAfW44WsoZSG7iG927soqcuY8gXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU4PRiRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A9606A32F;
	Sat, 19 Dec 2026 13:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU4PRiRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C851F000D9;
	Sat, 19 Dec 2026 13:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685571;
	bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HU4PRiRSnUjzOEzXrTLC2sVIFOcWueYp9tUahy8VE+0MuhkhaN06NTpwbR/UeeVxz
	 vEwEEV2l2PMn77rWX0Bi/bntVcH61iqsgcFQb8uj6U/wXokUzzLtHat05hwZhNaA/F
	 kNH/Mcn+cIUckgIO3q+IBslbH8qBPUjlcUK4f2Mlj9UzpGxUTPd+RDy79+csRQFQNi
	 vlEuBQ6C6/tPdtFcCgByInpPoqkagTMRt5uxEcl8r6NlIswjADIUy2uNQsWYBZFjm5
	 EfOgLshNiW/xCRRJ1PfHBO4YQOM+IGvUVDdeqzr32Ar6439dzhZtlZlTU53GhsdkLI
	 eXaRRXTFxOp9Q==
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
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
Date: Sat, 19 Dec 2026 14:05:58 +0100
Message-ID: <20261219-redlich-worauf-ansporn-e59ad71ccb32@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278599@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org> <sashiko-outbox-278599@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=343; i=brauner@kernel.org; h=from:subject:message-id; bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoE5V+QgsOZ20rd7/4Xcc8MRLy7iQrmuli5mX cGgQlLo2liJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBOQAKCRCOsFbVPuyx LYjRD/0ZDLhiksfLp59v/DcL1dt0W5fUTXQkmr6rzpzK6Hn4fetwwXyjaPUhWzv+egNbJXot/5x bV54+UL2i1BmNsPDV2ij8UTCc3uvURaeaGQ4dhfGx9dmKHe0lWntDcHPjyMgLZeda6goL0Xgg8M T4VT6wCEb3nfmaBRvudnJK0BwD1pEtmviu7UbSzGdD59ZZXj6Rg6xa7OPfkkwi7XRayY9i9M6Tn j16FkJ/Q35MDPVTc/n3DONCTArEI3FyfcQns5OCdyuqedKRri0ESbaw8Vm4tXLHJ7sz3y8aF48c chWN0BfzzOtkWu1rb366VN2BEU0jqQoiAto/iPeJaAGZB2hOO+U77f5Xhp9ILrAoABJuqF1UuwQ OS7I8XpfWvbG6Wfn3luSsWbQEcVfLkQBLotISuI2ttSNh79gYpMzyc4xN3D8mTxv35Y3aamdA7p BWBKXYxis1pDAUP4JGDYgJgEQM7uMwNQuUKo0ze2qdyCI+AFWbAsT/iy3joxiyvW14bYgTmVvxm YgY4OJ6hpnZH7VHP+WMfQRJpBkDD6AbZgJ0vX79C6bEc93nGAZJomW/8Nk0Gvl8oHvpkqOPcBh9 2bAWKd7xpOuOAqklusR8ck7jjhXe8Cg5AC9GiOL/bOvY74KRs2hAXehv3sc3faleQVasGC0//nP nyjK8YM9ZQL
 06aQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:57:30PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can pipe_end() alias a stale end on 32-bit kernels when the pipe lock is
> dropped without pipe_claim()?

Yes, but it's harmless. The end it returns is still between tail and
head. So the call just takes data that was written after it started.

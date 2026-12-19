Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685727;
	b=X+h11EAJiWqU5AE5/JjhNSDrSzhYqKPGuNbmNaRVFrbD8ruVwgTWjXZ9swI3lktdnEjc
	 AL/hFpY4v9HWsE9JimHjWbBsUvAWEKky5A+6rJn5mAmxPl0mpcDa/jyWZf4yeTqDDKJ63
	 sRno2yd8UgPEdlKmnue0gjO9nUJct6To0RQ6TsIwx4zjiX/XN2Tj1g/8RgnlXUAqFIRRd
	 8GSHyjzGoFUyVx2KqmnVMp90U8WshPbEpb/a98EbzST4ENJS80Oek/12c1YjgwVhBeSzn
	 nY4/J+XK5K+dtUtS7seFw6gltU7CSQ+JHZ7wLKQ++9Zv6J+JIGD2t7qmvEKfDu40zAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=;
	b=j4iWZuvocNsbIImF8o+0sKQ1NC8qZGLmANutTgX/Av731Hre1KgFOHJf7Sy3zCrlMOY9
	 PASmwfsn/zPEa0zKjuS2tHRhjpnlWYoqdW58/A2qIHnsSbQI8cB+EfJxDjIu40xdVOQii
	 BxpOVIwrgVtP7Sxf9vfpBd/NcFoup+tZCTtXiDbALHYyfJsW3WR8EM6W2POP1DnorpnTr
	 SRrp+lCWNxFWiuq9BAhRgL9xAHrlGgyyCjPIEFIZbgTJ1xqEjvheWhkEB/BIu6DxSgCbg
	 6oXze2x/3eZEtGH4jvVcfYVGivyjKP0FBv9p3UHZ94ApnOhFd8FfgUcjhoQAQg1P/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ez30kNXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8997F606A32F;
	Sat, 19 Dec 2026 13:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ez30kNXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA21F1F000D9;
	Sat, 19 Dec 2026 13:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685727;
	bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ez30kNXV2RLHRGSaqhKsEggu24cH2fUZjt8Jv6M5TZBQteCtRB2LT3q/G7FugONak
	 lAgCixpWHYTrzceuLJk1pEVQxEp4RlEWrryt0Wp9VhoLL3X9iWbch+/TCXO8Lnr9Tq
	 E/qFy5boHc2LrgyIEAdfbIua0DtVHXPEhqErep/w38ertTi8Z3ABqilRVDbuw88CnL
	 aYa3SWA5rZBCG8Cg8OuPvjzj1xmAHhAW/a6HabFUj+kiqVRnW3xythBfDNeoHnla+2
	 ubq0+xigosn+AWQBhS8tB9/4/0WziQjsdJPAS32egilVVvEAbjS2+PTo8Mn+B+759P
	 0R08eOI1hwODA==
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
Subject: Re: [PATCH RFC 57/83] pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock
Date: Sat, 19 Dec 2026 14:08:37 +0100
Message-ID: <20261219-prunk-unantastbar-entflammen-5b32c8df625f@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278582@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org> <sashiko-outbox-278582@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=289; i=brauner@kernel.org; h=from:subject:message-id; bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHWkdgzrtnZH50ZdupHwm3KRE/HPfGb3ejqS 3qkY/2tvQuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaB1gAKCRCOsFbVPuyx LRpnD/wJEO5hldtxGcXh2aplljgSq/gYMcnqvprex+yoSDXlW/SjZ7yfb//jpoihDiJN++NmRm0 WxAtl25Mu1+Q87lnXYySKuSdMOpEulEifoXgyqUuJgh3Y38x0mqEGTFg/xMa2evLIgk9DrpI81X vrtGufwwQs1vKmYOFcZwz/UhI+B70Hcdys6nBvbDU8HMGgHHtqlFpZsVOwLg0T4AqO2DtsC/Rm/ bwsqrerU+ld2pAyfYSUOozZ26n+Sk3p05m9+VCMke0Z2TqzFjzNH1V6XwVG4CTjdb20+bBUBGFe atSqcbKAFUf7MXKXdP5Up3/mg8BTmx06abQGLYd3FXa1wdac047nnSklcnImoaG09M8jy7+yOYf KmkA+1kusVKB4Qx3YbMCBWETC0/yZg875bXq4wXiul7+TJASFefHT7mT5cTUVEnW/K1l6lglfh1 kEAwckPPNsXojdCxZIyLicwpiWYjrVwck3GivhlLcdd99tMmoC+cPQTRhjB6OYsWQ5Td1oE+8mY P3JyfgQ9CDveTHWYzRrpc9hMer8Ief7Dwc4UIac5fgrsymHLp5QCQIAbSttspTu6lZ158/36LT3 JQiNNp3MaLZ1pdnpzNrzTDD/+vJFkUGfD5c1qU/a4jShHrZIJ/XDV24cwxlr20ICBKJg3ur9PtU Z7EeDAKQx7c
 3mrg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:52:05PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should the !bufs early return come after the nr_slots < n + pipe->reserved
> check?

Mainline allocated the ring before it checked as well. But moving the
check up is easy enough so yes.

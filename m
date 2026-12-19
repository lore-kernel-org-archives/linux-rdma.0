Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685994;
	b=UKE8SJU7th5b/JQyXh0z7+XhNusJ0OeCgatJ4TnQujhUItsBhDs8U0zBRzYTMgGwyzl1
	 w/FPBPBOaXJQ/sJ1ljpvlMHRObakzvQPToHw2bX0aIGmPXaL6n0LooOWB8ojJtk5ThXBn
	 i0csVogvT4jBnh3sLgoZLL+FeoIKNy8xkeHKMMxKvzRDgGWHd2/zwVHW+jszVS0LjQul9
	 NHN7R6+HoJz0oSYITteHrQE8MkM7SzAYJF5bSj2fFJJs3/OpPQlcWesAkcS2fCsvfY/jO
	 CJgPFGJyjxbPiCMEalMZeJUOOqorDzSJMQQYM7SuvYhBq8O9dCxeNYSuSTLnLb6BFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=;
	b=PKYzF6SGs+IgYhG4CnaqfkHuWoiPB0dnXu/4M/E8V6f3g+1TpLY+EYE813E26n32UBWC
	 8ePd+ZRPD/qRt2rt+slZxLPvGGcNlWTPX5X8zdVhOVRTu+kBR8b1en3p3DeGV9+b60WuS
	 4dK6wGKQHsOvP7wjs/8szJzW0KUwaoBNgFNFsIjVhZdRcsRr3z95a55tggB+yY0+P+pTY
	 IAU1Tyqn5tEfMzgVjDF7M6EpEErKmTqm88jkQsIkZ+X3KZHkDKlEKWaf4IRCxbda3WwnW
	 YeLQTp6RhO2SmDgmhd61bOvd1tdCRFvNGE8Sm+OkppATqt2iiNiHiSIjLjNhQ/ibkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aSp+/qDS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D075606A32F;
	Sat, 19 Dec 2026 13:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSp+/qDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AB81F000DC;
	Sat, 19 Dec 2026 13:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685993;
	bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aSp+/qDSa10hb0u775qyZs5Xmhl88VoNnXBSXNc78iznWap3ASbkkchFCR2Qof94U
	 LDFSTBc44y4MvDavL/U17wD+SEijUY3CWPhFjvzp9FZuUM2BfHeRQadUNm4WPTKyne
	 GrSBD694fzjeANith1x0jQWzx4DtCS6ntJmIvZLdItXkwwiNq4575f6X+MAwhbzDkA
	 22bVtuRrQWiRBoNkluF/gDbDqVaGmiE7FGMeH1QziQanLtb8koh9tIK5KKZKA1KCKZ
	 /UyYAIkqoapxqYMmKZDQHfSOTpr0mdXel1LOusTGZqWTOQ48RBvD+wQgbsqHzXX3Qg
	 1Tx6UZ9x0XsVw==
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
Subject: Re: [PATCH RFC 72/83] Documentation: document how pipes are locked
Date: Sat, 19 Dec 2026 14:13:04 +0100
Message-ID: <20261219-althergebrachten-gerahmt-februar-dd3438e144c4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278623@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org> <sashiko-outbox-278623@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=brauner@kernel.org; h=from:subject:message-id; bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoLg/hAKclTyeDW16E0r4rPd6dZ0HRsGymbju fp22ZoT3EyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaC4AAKCRCOsFbVPuyx LRi1D/0Szl0impDYl71LO8/KM9aU41/zEGH4yYAoVY3QqvkYc6m7+rdqxSSdlHq11fOpNRCPYYN KfA+6IMMFSdrB1k3xrm63CAlcyZtnoPhI0YLzaRekJvI2qFIze8Cvbd25Pd09GfCJmELk6cubQf 05as+M7Psmv+crKzC/5xOJvoSxb9k4UBczfMOuqsbKDDLzmOBoG5/K861YIgqOOdemE6s6PFTU3 zpz42XEDLJq+NRBI++qVbd2sX6NVKborChtV+gr8715gHFA+1EMV+DtE9UlduzZEez5tLELd6xO iQaRZflRmMJW9j9tu40S7CmTrnfkaxqQ8DJi99yJq/0rkwy0MFHP3QuB/BZNwMkG1IaAv2XofVd 4RmG/mEwP0RgC5YgPqRKqFx2/ND/nWu7eOCevPIYZJfTiZe6b/BChE1LuZgUhcWDgFJCXv+gnUz wzwJmEk4jMB1oFVWbJHdNvNqtmMTL5rwJ3JXYh9gfNJ0fnWzlOJpXXqK62NolFlQ8W3CAMzjCgF Y0mtUtyv1Oi8r5TNhTSrpjOkUaUQOnoqEQa5w3Peshmi/nmJjgL1rR41atjz6z+SNP8NJR/35eu pHxa92n+7pTSn6aDrXQY6aGaSpr4caB+Hxu1Vpe9eq9wvpnNns0QG4Z2z0aKYMazJCfyvExLx+U tqtLNgrL0v9
 AtGg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:13:47PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does pipe_clear_nospace() actually inspect pipe->space_waiters?

No, pipe_end_reserve() and pipe_read_made_space() do. I'll fix that up.

> [Severity: Medium]
> Can anon_pipe_read() and vmsplice_feed_user() release an unbounded number of
> buffers under pipe->lock when only bytes copied are capped at PIPE_HOLD_BYTES?

Yes, I'll bound the buffers they release too.

> [Severity: Low]
> Is this accurate about tee() and pipe-to-pipe splice() returning after
> PIPE_HOLD_BUFS pages?

No, they cap bytes. I'll make them count buffers and fix this line.

> [Severity: Medium]
> Because splice_pipe_to_pipe() and link_pipe() only clamp len to
> PIPE_HOLD_BUFS * PAGE_SIZE, can they hold both pipe spinlocks across far more
> than PIPE_HOLD_BUFS buffers?

Yes, see above.

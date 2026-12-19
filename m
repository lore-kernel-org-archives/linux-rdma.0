Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684951;
	b=BmRfvRGEyvvstLif0+OuQ+WJpkn7HN3OYh8YowkyK/EqvSYe0JTt0burQkXmz7riXf+P
	 +s6OSH7SW5TTf51U2czGD+odA9pX8VpHWrR6Q4KTbEONB59ZbT5Wlelb0jJv9+lDL5En0
	 Glyra7tmw6P/+SYWws7RyOQLho9vS7Zh1Alno4aUMeNsuffZBkvaGnvAQhY1Afp0z521q
	 2AWiYbS/IEHh94sPiskTYbrd69sIbt2pHB3REKCHvZjMIhpiGBoYqFbPVOEXhPeVN6AwH
	 v09gkKU6a5hfFBjPsRjMvJ14yK45Fszm+SuPSYCQCtNnJDK3P8GTnWVsh12vxIi56eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=;
	b=fZjf92XTaM5tqTWXYh9pkL9R/sQBbgjMGAJiqzzA1/Ur8CtOJW985B+2Jl6dMCNyUKrp
	 Ut92K501F2+zceUEs9YEKx3UyKa8hidSfVXEkg1etKTy/G3JZmSc4ztmVZVF8VkUmPDRz
	 j9Gt2iCwLgDaB8cs1lETAL/dsexLNC7N34+8uFodQyhLsvt+TdlVjlhitU+VRHMkmSOmW
	 aHxOvPIyUw8B10qO8wd9ZkuPN4f8wRWQ9sa+PARG/OLo6UfrVTfN20SWWNa/I7FRqpSlw
	 VC1gUBEi7g9oT7I51xCx0aZuAMNEYGxNfoWaDOpznuP9Qza1Adje/wpzN2L7rDY9bMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWrB73E7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CDB606A32F;
	Sat, 19 Dec 2026 12:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWrB73E7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F73F1F000D9;
	Sat, 19 Dec 2026 12:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684950;
	bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SWrB73E7tYbkh5qxx4nq4mwySMLCDPHu2ajYHUKYLkup7ahnZdLZmXnJYcIZa29mz
	 GoGWPzXl0S/CfIaKgBgTttOFiXtRh/33FUb686NtZgRzrdwjsSqc3dfboquWAdjxYD
	 2ddJdVwNT7Ts3LvJmGGEpPSZhtRYXADjcKcGy2Zexgtd7o2LFboak6xG3l9N/+xc+w
	 FUXEIGrWM6zojl0bXlW4wtfKk4iEmONNhsyZgQC6kTmqvDvBKcE8+v7drnIab5g7WN
	 5usG0C94HmXMpfK1b0G1y9KGJNt8rgQk3lMRvR0gl+AOZAtkEP5fiXCRG6c3PVFWAy
	 EzsaA3S2LDfUA==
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
Subject: Re: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
Date: Sat, 19 Dec 2026 13:55:40 +0100
Message-ID: <20261219-infekt-leitplanke-wegfielen-0d246d454bd0@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278536@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org> <sashiko-outbox-278536@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=234; i=brauner@kernel.org; h=from:subject:message-id; bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn7OGNRILtDdhjSZ1vFuE/AT4YFbP6uKgfVBC Q7Q4n7K/7GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+zgAKCRCOsFbVPuyx LR5bD/9b3D5sB0cRRSiU2D2spuCCKnh/8F6pzQ7fb1z3zVR0HDaP+7bEMRMyQbw52UzZhu7oV0U 9bZ4k9ZYlACAf9MDixQ6hWI+3ruhNNglATJ+TfoO4o6CY/oOGoc80NsdD/pQK1YkL1bVerE8tHd O4AEbL7LvlsSzFdvB6hjXyN7ZSel+xuAxAhie/dpVoJ6DUGrCzUad+1s0OGBelajHZkW58URYLo iC8v+WDj4NofLhxTHJotqsSctBkdAwXB/qcl8YoLAY1WeMhphGMPZBSNJJoxMRNjV66mDhpGkEy 7xFB4AwwLBUE7Ft3rFBc6I35mQ71P0jZ/72SdzGIOXkYga69Q5XXy44jeC+RHz36LvoHPewryel ZNyDHAQNIVLlHLlFAevTC5Q6NhGKp70Xz6wrfIkzY/V2LTyEHqb8UflqXzLKSYff88aCPOPs0xE 8UoXPR3POWUIF3MZi97m8UYjBBCwkXiMqqEQYDldYf+uO8kmO0yfKu2i9IrcKhIy4rT2FybJY5J x9yYbtNhsIldAfcLjbMadE1FAujGhm77yclqjRaAYiwRHWFupRuaHyHJ5M9auqT45qWNKWkQZWM /MF9gJoMLgCUQm1LkSh+nzAkLDVk7O96MsWPOL7AjLd/z+3CjPV58wdXxB9zKoUaAd16sQtwbjD fv7zwu25OtH
 gFLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:37:02PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can pipe_readable() and pipe_writable() in fs/pipe.c be converted to use
> pipe_is_empty_lockless() and pipe_is_full_lockless()?

Sure.

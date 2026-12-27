Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356802;
	b=gMoCf64cQCztZzcUBXdYtM8a4Xb2ixwGQxYRGSxtH0NuEoY75mg1VCr3RYgUu3fyGc1o
	 LTtzZpD62VYtrZFcUZz940zV7/qjYPXwW6mExcWfxiTKz5gEuVlqCkvimJYnZaU07DXsa
	 Jsw7KZvSBeoU5Bhi5tvl+dXuALATzhL8JG6qYpRUpfm3ECdtUwnB+h164ImePR9a1ZzkX
	 3FoOih4ne1pQfn515e6KpyvQWeHJIdphOXeEhDUzNmMr3NF0yeegqsVjHwIxlJQ6wozKv
	 ueZXtsK/0YRgFMxzJboxH0luSNcrhHRIuZSMldz4TuvJgre2ui2rrEa3cNnPsuZ38KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356802;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X88GehA5zkbS66WWJmi1qjVlnjkuogECqxeP+GLInQQ=;
	b=J3pM5fDe5GU1sZ9NQNu1UR5Q1R/pN/ISi0b43wihowV2AcOtdfH8Dd1WK6gAoY+YfOyT
	 rYGwQjibFanbjWUF8fk4XjQeDf/hY5Cfre/tA5geMfvGyowaUWtMnFjxPFZT+u8aVR8mM
	 Wn3x3fCFINNbcFCqsGyOc+Ur31Qkg4eoWZSp93NEWJlpSJeEPjOf7LdcOlKuZ8ncoQVu6
	 SduHtikWxY6Ng0SOYBhyESyoI+Li8yJ72Eg47CI0OfUXbesGhaBAYy305t33+/M7/QVVH
	 wZl6ZWS9l7ILki76pk2PqU2lpEWMnC9hFbgkBUbScpvzmnOCUxLMBFZxpOIeU7sq6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=XW47p9JN;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8F6606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 07:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=XW47p9JN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356800; x=1798616000;
	bh=X88GehA5zkbS66WWJmi1qjVlnjkuogECqxeP+GLInQQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XW47p9JN6CsCrf7+OdQdOFwi8pb3Aink6MdrLY6kPiRNZffMizYreVY1fBHSdtHIe
	 f7nklLBqTtnz9UDIrc50kTY4OIMr7lDPhdYTGXHQSQjV4/nhFuHacFo2U4rDVoiaJO
	 aM78jjb+L30UNtAOlniQEE2oniBmyhx/fv2P8/F2ju9LpncwrwnOVLNqwDq9MDJZb/
	 MF+TMdBt4niZ8Vyb2DaD5wLdKWGAMO5+epLGTJE8Wunj1rc0K2gzcy/7tOVT/+IImd
	 ABIUmGOl5j+/X3QeOWFyVfpryCN+2l5C/7zJvkNstS0gchx2UZafS/8T0gCzLrY2Ea
	 4i3KoJEXkgTeQ==
Date: Sun, 27 Dec 2026 07:33:18 +0000
To: linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Nelson Escobar <neescoba@cisco.com>, Satish Kharat <satishkh@cisco.com>, Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>
Subject: [PATCH] RDMA/usnic: Serialize final PF put with discovery
Message-ID: <20261227.bug84.82ad9fa4fddab480@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 27580646c7e7b50cf4f5a8f4c201decbde509e22
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The last VF can drop a PF's vf_cnt to zero before
usnic_ib_undiscover_pf() acquires usnic_ib_ibdev_list_lock. Concurrent VF
probe can still discover that PF in the list and increment its zero
reference count. The release callback then removes and frees the PF
while the new VF is using it.

Use kref_put_mutex() so the final decrement and list removal are
serialized with discovery. Derive the PF directly from the kref passed
to the release callback, unlink it with the list mutex held, and release
the mutex before unregistering and freeing the device.

This issue was found with static analysis.

Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/infiniband/hw/usnic/usnic_ib_main.c | 26 +++++----------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/drivers/infiniband/hw/usnic/usnic_ib_main.c b/drivers/infiniba=
nd/hw/usnic/usnic_ib_main.c
index 9336dff..cb609fa 100644
--- a/drivers/infiniband/hw/usnic/usnic_ib_main.c
+++ b/drivers/infiniband/hw/usnic/usnic_ib_main.c
@@ -474,27 +474,12 @@ static void usnic_ib_device_remove(struct usnic_ib_de=
v *us_ibdev)
=20
 static void usnic_ib_undiscover_pf(struct kref *kref)
 {
-=09struct usnic_ib_dev *us_ibdev, *tmp;
-=09struct pci_dev *dev;
-=09bool found =3D false;
-
-=09dev =3D container_of(kref, struct usnic_ib_dev, vf_cnt)->pdev;
-=09mutex_lock(&usnic_ib_ibdev_list_lock);
-=09list_for_each_entry_safe(us_ibdev, tmp,
-=09=09=09=09&usnic_ib_ibdev_list, ib_dev_link) {
-=09=09if (us_ibdev->pdev =3D=3D dev) {
-=09=09=09list_del(&us_ibdev->ib_dev_link);
-=09=09=09found =3D true;
-=09=09=09break;
-=09=09}
-=09}
-
+=09struct usnic_ib_dev *us_ibdev =3D
+=09=09container_of(kref, struct usnic_ib_dev, vf_cnt);
=20
+=09list_del(&us_ibdev->ib_dev_link);
 =09mutex_unlock(&usnic_ib_ibdev_list_lock);
-=09if (found)
-=09=09usnic_ib_device_remove(us_ibdev);
-=09else
-=09=09WARN(1, "Failed to remove PF %s\n", pci_name(dev));
+=09usnic_ib_device_remove(us_ibdev);
 }
=20
 static struct usnic_ib_dev *usnic_ib_discover_pf(struct usnic_vnic *vnic)
@@ -636,7 +621,8 @@ static void usnic_ib_pci_remove(struct pci_dev *pdev)
 =09list_del(&vf->link);
 =09mutex_unlock(&pf->usdev_lock);
=20
-=09kref_put(&pf->vf_cnt, usnic_ib_undiscover_pf);
+=09kref_put_mutex(&pf->vf_cnt, usnic_ib_undiscover_pf,
+=09=09       &usnic_ib_ibdev_list_lock);
 =09usnic_vnic_free(vf->vnic);
 =09pci_set_drvdata(pdev, NULL);
 =09pci_release_regions(pdev);


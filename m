Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721183;
	b=hVzFGgOu2bEysXNIYTC31BE8q9LGOLqSi8qFkG1npjsjBIgTZO+oPoDXatWbEBm9r6b6
	 vSqhpL8TG9nzhbpvZAqa/v5iW6xYxxCERyQ70cdKLCgYJoNomojlsK+FwSWVusJz9Ankc
	 iX/ubHh1iBa6ZB0YRRLEZEAod+b91d/89ju3QETJfK82afPq9ye4DxgvGwr7T+7cps+Z2
	 x2UsUWiYkgA6gis/wYxvlsQjSCWs6N+T+w9b4Lnz273VvHVIjwEjAYYCBvbkKfEZEPoX2
	 SQCzxnDXVljLErTLVVUecosY+oloIA1lcr1zyI29ZzZ7AGCnQbCKMGaNHW+pD75C1cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721183;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kQ0Ifck9xlKTOt3p7AXnDujNw3R2Sgqyh+tESqwFRpw=;
	b=HQcStCucgpSeBHc6i9jdWtOjCn1KufwHXhQijYfXdOG1xItk5PmcGtlBD8ogans4UqgL
	 O4enj+aq0rs5RovYATEzy0Ivp0fZKVTo/A1Q/dEPR9xKWNMi79mvD+IibTc4nz379c6+a
	 8bGS8RyCw/jECdGIgeZuQB/C28/aB5ryGejFDySgDLUdbHBdXWY35+EQYe5N+79wmnCfB
	 cFSk7RIm6osQWehdDFprhhoCcY9YOcV4zJWPASVJXFc6QL2m2GnH2ZxHtHn+H+KoTs8au
	 Q5fnSN/dwElw6hk6Tgda/WEJK1vMMsmgplCKRN/KgFcEhQZ/MQYU9npzzWWdycHlQmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JyNjgmPl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.47
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013047.outbound.protection.outlook.com [40.93.196.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA9E606A31D;
	Tue,  8 Dec 2026 09:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JyNjgmPl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lb7YHp3lPzXE3O/hOd0E47nip6aTPj4FuR71Pkm8l+68EgeFNlVpV6IMasu2So0I9kjhChNRDHF8sNxWC54pteNDLiI/K1hztQyrYTkw6OsZ0kktXc+myyYyJGPs7uK5QXI7OHU4z++R5k7CJF5oK8lQm35akbUMJLBvo1iCH18s0ivebktwXg1mTcebKMPA58Pyj2BhZV5/upj2RfnZ0S26jF4iriYh00d3+98Zg2g9BBbDyM+/1Oz9y9MGIA7LYiRErcEkLFALJrGC+Gc40xKZCalXdxZB28HQ6h0CEThr1DdpkfqMFaTvuNlVSNatudKrsFv1nrWzl0+qxCieJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kQ0Ifck9xlKTOt3p7AXnDujNw3R2Sgqyh+tESqwFRpw=;
 b=aRHvBlzhpnHouvvJxRycPRN8YLJxh4iwjZl5NEGJyHGpSlkej/VkEnZ3KTIW+8BeCheCr6/SVpreq/9w6LkFwTVWPVa3YX2j2XuhA6Qf0h57AKdsr3LWAvsxSxiU836jEe2kqvb7naWyCVFD8GvBQLCI5uzzXxZPqcCmUOdUXxjTg3M971nLJrN7Q1J+1r3dogNhdSxyBgBwdgbg04+bE0wHF0lzlzLmhgUxuy5T5ADpVwbNg99PDpPO3M+F+ruzhu3pDpmOr9yf4gbhtopIbadtD6k6j4EoypDIOrVqE98l+uN9A18xDen3uDhhhDTRPi5KU8wX5/ICL1ut7rTYwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kQ0Ifck9xlKTOt3p7AXnDujNw3R2Sgqyh+tESqwFRpw=;
 b=JyNjgmPlTuq1d2kQp8ECZ36CJAOppSPLiWCkj/VE55g4HNfnmTQjUwI++/BVcJr8MvOEU+D5vxFumO0IjxM+Nj4FHPKXJJVLss5jtxw7tq3uyL6alN4hkfJIpB38QlYzAgN1jY2MW0SBX/MZE0OPESLFuOojNpFt28wWkktgbCJzJCv0tRAj+/0k7cM39oQzn/WIeZ/VKo8yUS0Ov9GwPDW/ybApPDRv8M9VZ6yXQsNcEnd4/mQ/HnqB7anr85V8ab85nJDh+36IUZk2TVtyconsa3NSTX6DL3ANaZuf75eWh5TucnkQGucujn89ZpRDv8MQ+3qY0nex/LC3N/FJPg==
Received: from SJ0PR13CA0076.namprd13.prod.outlook.com (2603:10b6:a03:2c4::21)
 by SN7PR12MB6863.namprd12.prod.outlook.com (2603:10b6:806:264::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:12:55 +0000
Received: from CO1PEPF0001885C.namprd02.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::9d) by SJ0PR13CA0076.outlook.office365.com
 (2603:10b6:a03:2c4::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:12:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CO1PEPF0001885C.mail.protection.outlook.com (10.167.249.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:12:54 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 01:12:36 -0800
Received: from nps-server-23.mtl.nbulabs.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:12:31 -0800
From: Shay Drory <shayd@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
CC: Shay Drory <shayd@nvidia.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
	<gal@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>,
	<mbloch@nvidia.com>, <moshe@nvidia.com>, <ohartoov@nvidia.com>,
	<saeedm@nvidia.com>
Subject: Re: [PATCH net-next] net/mlx5: LAG, allocate an ldev for single-port SD functions
Date: Tue, 8 Dec 2026 11:12:18 +0200
Message-ID: <20261208091218.3480064-1-shayd@nvidia.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20261206184052.890869-1-tariqt@nvidia.com>
References: <20261206184052.890869-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885C:EE_|SN7PR12MB6863:EE_
X-MS-Office365-Filtering-Correlation-Id: 26ec39b2-932d-432b-d6aa-08df550b715d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|22082099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hXW2oYexGqf67qCouwAkLmrZSnKMHr8nFvsiLsW9JhuVhcjRMjEXmbC4PAETkLmQE6pk1ix+Abq0umBOtetPD95vTiSzHo/BFzet1MAbRyj+FMHQYupUKwmGEz8tkBvKA12rfpXqbes/9lUla1MeeAsJlh5de7DyvtfqgIEKkrKxbcNanB/0Fi42wD4T66/yH5ZvbVfqQkly7A5gu9r+xEw6Ge1COjTbWKPC2dbMBCiSsjzGDVR5f+IJZN6KxzuCqRo7kJxsndAWiKFGjDsVf2kDYUlO7KxtQwpPpEbaE+ka4NXkR9UUiYLwwiJyC8zKH6OMFN78TuyraEidQBQfbnwdX3xNNBHfkyMMkX1osogTt+R5wSSl5CDrzxu3d4gDM87j2Z3HTESWmkG8R73ky0JjlDV8G7cSp3wjnux5tRi8sef8UTtyzeT5JeK4FsbxA2OvRzqoni3C4+dnHXK3btPXG0zUq5KGOjEti/7OSvta8hzffDqFUKnUjWmO+8mC5J5SKNGghJMUcD8ToRZxF56tekvqEYOz3eg4Pczz/AUgyDmjdnykirGvtZbvGQugn58y6ubIqc0I5di1ETEIeP7q9rNgHSoxEccvgs9Z8eLbMBYMEmmp7VYvGQJ0uJe6dw2H9qboxMrmLzWq+EUXDj1f8ZQJlezwBEwv+2ztipZkRKVezIgci6cdI6DSxQDNqN7KOuexBTZ1L+BQZt8MIQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o9LfR+2I7h5kp7mSZaRyswJmzJ3w27fiBV4abqpF3kQC07n1vooOmMOBorUlOQrDqB7FWr/YM5tp0XpmT7oGv4y20JnLVlk/hOMD2RQNPOonmUXDY+K5a7x+Nj2DVAGCm+qL3oeJ3fttTeGbjMdXZYvt0lQcmya21DnSPdAyOXxftplddAGJ+UpvI3Q9L3KwAQFef7bmnCFn+zHGSdJPWb+UplxJ/es+TuJRYakyU5cdIQ9r5SdKDO0FplO4v0OaGfLx05zz7L1mH/sybbhHCjbcGdSbFWF7UwSIcxp0D9C54FUOT59srfR9259d0rByAo9p2z6iwOJBe8JsZ92t3jg4Gbc2y+oiHp2yS4+A/R5Fc1OL5YOkg/J3AjlYUgdRsImiRSrRZiQwMWbviwv2daYKNWedb1SmTPqEY9F4oHda2h3dt5/GqjlDy08exjQh
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:12:54.3910
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26ec39b2-932d-432b-d6aa-08df550b715d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6863

Answering the netdev Sashiko review of this patch:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206184052.890869-1-tariqt%40nvidia.com

> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> > @@ -2549,11 +2549,20 @@ void mlx5_lag_remove_mdev(struct mlx5_core_dev *dev)
> >  	mlx5_ldev_put(ldev);
> >  }
> >  
> > +static bool mlx5_lag_sd_single_port_supported(struct mlx5_core_dev *dev)
> > +{
> > +	return MLX5_CAP_GEN(dev, vport_group_manager) &&
> > +	       MLX5_CAP_GEN(dev, lag_master) &&
> > +	       MLX5_CAP_GEN(dev, num_lag_ports) == 1 &&
> > +	       mlx5_sd_is_supported(dev);
> > +}
> > +
> >  void mlx5_lag_add_mdev(struct mlx5_core_dev *dev)
> >  {
> >  	int err;
> >  
> > -	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev))
> > +	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev) &&
> > +	    !mlx5_lag_sd_single_port_supported(dev))
> >  		return;
> >  
> >  	if (mlx5_lag_register_hca_devcom_comp(dev))
>
> [Severity: High]
> With this change a single-port SD primary gets an ldev with
> ldev->ports == 1 and virt_lag == false. Once the SD group moves to
> switchdev, mlx5_sd_activate_shared_fdb() creates the software shared
> FDB. mlx5_lag_is_active() then starts returning true for it via
> __mlx5_lag_is_sd_active(), even though no FW LAG exists.
>
> On the IB side, mlx5_eth_lag_init() then sets dev->lag_ports to 1 and
> dev->lag_active to true. mlx5_ib_lag_should_assign_affinity() only
> bails out early in two cases: virt LAG
> (mlx5_virt_lag_is_supported()), or hash mode with
> port_select_flow_table_bypass. Neither applies here, so it returns
> dev->lag_active and skips the
> num_lag_ports > 1 && lag_tx_port_affinity capability check entirely.
>
> As a result, every RESET->INIT transition in __mlx5_ib_modify_qp()
> programs qpc.lag_tx_port_affinity = 1. Raw packet QPs also issue
> MODIFY_TIS with lag_tx_port_affinity set via
> modify_raw_packet_tx_affinity(). This happens on a device that has a
> single LAG port and may not advertise lag_tx_port_affinity at all. If
> FW rejects those commands, RDMA breaks on exactly the BF4 configuration
> this patch is meant to enable.
>
> This looks like the same problem that was already fixed for virt LAG
> functions with fewer than two LAG ports. Should
> mlx5_ib_lag_should_assign_affinity() return false when
> dev->lag_ports < 2? That would cover both cases. Or is there a reason
> FW accepts a tx affinity on single-port SD that I'm missing?

num_lag_ports is 1 on these devices, so this has no effect. The ldev
has a single port, so dev->lag_ports is 1 and get_tx_affinity_rr()
always yields affinity 1, which is the only port the device has.

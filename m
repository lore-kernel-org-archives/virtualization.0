Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.51
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587704;
	b=beMByOIAX4NtbwQb0qcZRRUSSjPJe/+Z9xLMF1w/I33LbaB/Y0VcOaB5uEFJ8cDpID1t
	 vywF6pjQnpRXoVwsSGM8cvAVwMGf2VbnqIPusQtfXv/EyC3ZmBt9gfAkECAYtRSOZoEnm
	 U1RqwTzyc1K9RJ/sV04LbSyyG3DFGe6v0HUw+4TBbX7Nufl64M6cevPjA9Zi1WZcORb43
	 2oOKXH24l8ZCifrdceyd7rvQrWeC4II1JUO9NCcTrnDhxYXSwiv7Cxm8D7YisvBqCUfab
	 FboufQEr4haYnsDmTegBumrwuQJj84PQxfBW29Wjw1SdqAwQmOGB5+vHE6BMml72jDg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587704;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7bznwf99RGI0Gm/6U17aEaBfLqwCDJmp3DWNoAzqr9I=;
	b=Cuo28HfC0q9png1Pr250zPqxliSpLUMLhPGDvJvsniqp+M2o6wyuS6lESy87uM3oTdWf
	 JHxzhNwA24GThplc8bPF0W7w1k7X/L3MYhC0t24fqnkXiB3kBinzLrQfN2hpvwCcXkzT9
	 hAbZBiE7kNdk/YRS49B3ttGZpGHMm+sSAr4kYzEgk4ltymsBhlCLa3JPB49/xj5XjD7Us
	 XaIC2e/VN9qAfoooa0Uwyff9afOMwxrCw+P3q+/rxvICaxEENcs9+mUcXKlq76hl8WaxS
	 Ar1cXqeneqVN0cutj8aMDt1EAA8XT/7XoqF+Dx2UWVvrly8svQ4ub1SuYQx3j/nHG4g==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=KdI6TtTh;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=KdI6TtTh;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.51
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011051.outbound.protection.outlook.com [40.107.130.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C546C606A32D;
	Fri, 18 Dec 2026 09:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C546C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=KdI6TtTh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=KdI6TtTh
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=yv+OAqYYkfObFkJ16b2DCUqG1Zq/KHsUFvTXklJO2/4MXy7C7hop2HXIgn4oGN+8//eeKbauJMCOUobMbwI6/yaeobfoLUaE93g6QV1ehN1XFh6Vz/JSGRajqzsr75yjzzOknmMKNPimn+jY/A3r+t6GSa/WQiSEnz9qOcswbTYexGZAilJ6x0uqlG7VxaUZqwbwY/FlmaEQBLSeAhsqvX1lyLFnBarbnRmtjarayCPID0GelOqoGFexWFA7JodDMKs4N0TDiA+g5SHg/eU+x+8aD734aekXdAtjCs4QyZDFukshMD9hTDNGGFUwPkeIy0MzJP4xThUQgOecGgD1dQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bznwf99RGI0Gm/6U17aEaBfLqwCDJmp3DWNoAzqr9I=;
 b=QhM+pvIkaIggNogYSSas7q/CFLuNrjQaqebQAmgYmmmPJhO8BTltdGU5Dus1tiWewJ0LJGPOxTOFbBEjshus4K/CUliMvOlN98i+u++XhxGbUe9TkrEgi2oiY0QnFP4ok8BLySh6IOyvIQOE9FEvMmiqt+tVqLmVPtiEsDG3xgjsNzpzY9Icv1sQ7uxa6UneByI2oXSz9DYUDdAaDVCwlGWnKOFbDl6qfSKOZ9ih/sjV0ukQNDyApKTWmgn7i0w9g5b4squVfKdCFce97qitBiMv2QWXdGMoTfY2pGD7PH0CaMaitCmWF3SrdGVpZpbnshTYvjbqUaFA3cJ3Vp3cAw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bznwf99RGI0Gm/6U17aEaBfLqwCDJmp3DWNoAzqr9I=;
 b=KdI6TtThpTmSP4AaIlyrCx5GTKB08q4QvHtRyHC/diNihjcAIPKr9tbag9xEuvVE50wpNly7E0d7fnG4RoHH0tWM2dYNyWTH0xH8Axs2dZETK+wu5LNjk1mYmgEe6v5kB6evQPY4O88/P7kBuADpxrgUXUQYw4/VSUla1hCqtZY=
Received: from FR4P281CA0200.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:e5::9) by
 PAVPR08MB9507.eurprd08.prod.outlook.com (2603:10a6:102:313::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Fri, 18 Dec 2026 09:54:52 +0000
Received: from MI3PEPF00008481.eurprd02.prod.outlook.com
 (2603:10a6:d10:e5:cafe::77) by FR4P281CA0200.outlook.office365.com
 (2603:10a6:d10:e5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 09:54:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008481.mail.protection.outlook.com (10.167.240.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 09:54:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gwd5LimMUSq9JRDo5LYXTNuOuDre6nGDZD2qq1uooul0ptsmE+TYkzcdaM/KoIOFSQzAf2veo9Y6GsZHBddK/JvucqpWw33mWGlXOCUr1psG4GTmZ3riF+bp2vJUJ1cQkOM1M/QquDp05I9sKKiuDP3ad3rwIw6uMIef3ksCQLKwM7ih9WbZ8Ln4Jx9I5tIkMRe15Sm50fKqt6H5tqu2BfBOHQlUFw59uvjI8rEFzQFxuSjWTSk3By8rPbLFpmlImRaEJuXB030GTTq9Eg+O5ou1kXb0L6JKG9obUZWaRMP0Wi3JmjGZbO64DVSv6BaXJIO5O83D0M9PxXDv+S0WEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bznwf99RGI0Gm/6U17aEaBfLqwCDJmp3DWNoAzqr9I=;
 b=OgpOgc3hdZVGgXBznOFdFBmozCDQh5LWgj3HG7yLr+sfAwOCb637YkkOgxlnOs1Wb2xWCRr7UcD6lo98bnTYuV1ZEDkYAQz4WYzWOXKfSTR9MP6Yc1QPYJrWCsv9GtKzLRlm/JstKvFzBgoCDNylMeDlYtXFGAB82qFOWMSDeg44FMMOjBLfe2NgKN4SYKtpx2SKLekTOQJ9HQ5LibKiTO+LUvw3YNYurIqG+mH6NN7JK53cUN1Jg+oqX0q+a8Q0dfDxKrh89DwAIgU3d5UOnuAWz3zwTaEzMWpP+2jyxJIv9m99vpO/oKpDFxsYnTnJ5xhgY+JBFCshisT/VYx9lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bznwf99RGI0Gm/6U17aEaBfLqwCDJmp3DWNoAzqr9I=;
 b=KdI6TtThpTmSP4AaIlyrCx5GTKB08q4QvHtRyHC/diNihjcAIPKr9tbag9xEuvVE50wpNly7E0d7fnG4RoHH0tWM2dYNyWTH0xH8Axs2dZETK+wu5LNjk1mYmgEe6v5kB6evQPY4O88/P7kBuADpxrgUXUQYw4/VSUla1hCqtZY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from GV2PR08MB9229.eurprd08.prod.outlook.com (2603:10a6:150:d5::21)
 by AMDPR08MB417246.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 09:54:18 +0000
Received: from GV2PR08MB9229.eurprd08.prod.outlook.com
 ([fe80::4dea:4c1:9d33:db7f]) by GV2PR08MB9229.eurprd08.prod.outlook.com
 ([fe80::4dea:4c1:9d33:db7f%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:54:16 +0000
Message-ID: <1ad3900d-0466-424b-957e-e7c61e0ca826@arm.com>
Date: Fri, 18 Dec 2026 09:54:15 +0000
User-Agent: Mozilla Thunderbird
Cc: usama.anjum@arm.com, virtualization@lists.linux.dev,
 spice-devel@lists.freedesktop.org, linux-kernel-mentees@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/1] drm/qxl: ping the host from a delayed work while
 release fences are pending
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>,
 Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>
References: <20261214165241.150150-1-megia.oscar@gmail.com>
 <20261214165241.150150-2-megia.oscar@gmail.com>
From: Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Language: en-US
In-Reply-To: <20261214165241.150150-2-megia.oscar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PR1P264CA0139.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ce::10) To GV2PR08MB9229.eurprd08.prod.outlook.com
 (2603:10a6:150:d5::21)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	GV2PR08MB9229:EE_|AMDPR08MB417246:EE_|MI3PEPF00008481:EE_|PAVPR08MB9507:EE_
client-request-id: 0daad87e-0d62-4cd2-a970-c8bf69a6e66b
request-id: d6667b74-37b3-4017-7386-08df5cece0d9
X-MS-Office365-Filtering-Correlation-Id: 11b8564d-4b42-43ea-1ff1-08df5cecf62d
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|11063799006|5023799004|4143699003|56012099006|6133799003|3023799007|22082099003|18002099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|261009223327099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 A5JXAMbm2bmfQY9Bu9yzha9H2rq/T0wvehH2xFC5fjjpuElvv0K3D7uVNFExDn9zJYLrPUhOjv8WLwb06hbWD2B0m0qBqhAf62C5XCMr+Ya/UEZODQ5eNS87tf56dDuAUCtIpCt9i+kIuSAX/UgIHeCr0VpQIxEBgTvGJEXfbHv7bBR8lep00KdzrCjzG2SEo+MJTa71AVdhflP/GMciFSaOS2Pf41GCHOQmfGtpFR7bMAC4OsGqjt26HAN180HAOE/54kRz8p3bY2ohRXr8wOIZOgzMinGasOTZugKspJ3lNKJlj9fMXysAaDDOwMavb6qVd2M/NisALFlc9+cYZ7i1QA7i43avw6UN25+ChOCQ2pg03jBfdsy+qFJBVPXTl7utxZMMYdHH7RlP5l55GgfI+G85EUkE2fXgbC98Ulqxc2jPhf9xOH+TUtPPKAm+jrX/HFQPCO6WmzdYkwHRIfraMMEVGne4OsIjO7eggmNycoCI53JfXU/zVpLSgqu+TifqGCRn2iVJPZK5hOitfFWCR1R1LCBbW7iA84Sd88s9u4G06/9yvSa9jApI1EicN7kEU0GCLZRwlGyIH9srOh1ZxcCl5PXabupHVcAV0XC7MRIC+kgUUcCbNmNHNvRuOUxsMfRLEGb51UHZOxcIzymEhLUR+YSIwB4yggaXBL4=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(5023799004)(4143699003)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 M0GbkKW15+5r2/BFmOLB0cHo42S35NYPRVqO1ZhueXL1h5WTE0YaMcLQ8ez+F+fxiBu+vyAqJ71RfN2SbCiI82vHbvnGJNfD9h68t0rXq84tgVrznS03wAkl3Q30IQuUHnbW9UDdfOzlHfMT+jBw26WUUu8PCJpVHaanwpfvw7uYFMvEUtLATBKh8B0ZIz6bOyRXfSC78amJH8iSxrNy6oHkAD8UnlV/HVj8PBSFdgG4iHEsR9dul1P4yZkqeaN5r/5FwVjaOilcFb8/td9kgefG6NsenBVnuRxNXAjyOHPBc/huEOvXPHudrX8bqps4bKtQ+u3mZXuutVGT8t/heQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB417246
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008481.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	d6667b74-37b3-4017-7386-08df5cece0d9
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|35042699022|376014|22082099003|18002099003|10067099003|261009223327099003|261021123027099003|261021121427099003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	WEXaCxzNw4WDJZRruB8neO6s9D25OnTiDx4jKAe9HXxweTNyHB8WDu22gM1jZiYH7WRYEThdVl0q3HNmJbhE+VmED/kOWJV98yHB7qJ+iNVSbAqKe+hbMN/cdgflw98Aq6V+ER5VQnlH2VGGT9sSNZjnGybgB3fLmRiRRfePr3XUozVYgS6XbHkVGhE9acmb8L5qXjxTwxOJEHiSbK1lKyXmTM3exlbGhxmOnIjNJdEAYA+oIJUWUF0OQvB6Ur10fGExmf+QY+TstE5zDQYEUOGwg6YbVPYTbWM4xmxd/G81Ojg9IFr6asNuT4B8O6jX0MaCUVcUKkJD5PQj8+gPdUOtdn29w9kJsl5SIXDuVzYxMN2uo7gdl5aMTN/m2M4+MK6PdoSdEkbFTizQdHe/bV7x5sSDZVyratVo8HvNpajq2GJWAGuAD2Fch1iCqn7rJL6qwsRr9M6pcTzE4GIHyb8rqXANwZgSV+y5VEFQzLyXseuZMQwMG2d1javXWdFumAHNDaMIw8LC13jyh2x2ZQCb0S8NnPLtpbwTL+jdTArJoXtSVp5sfK+RDnAT6DbWYCjIvADNzFyVcIjpyybmaY9OI0UFEuPx0CFrtN7opMen3ulrC6DilZSbF1MPPON9NUITDN/5C6VT0Q8hxPxkGwlcg89VgUa/lvM4zWvnsHROlYNnYed96kESqSLgnlC/Nje8EEBUslwmWRl8zKgtNw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(35042699022)(376014)(22082099003)(18002099003)(10067099003)(261009223327099003)(261021123027099003)(261021121427099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jGZZC7tNUMLfQOJUhj9AN+arhVYcnQU74+eEXntryY1W6boIXMaAwqa32Jn/9mg+E1jfMe1Wrx0bQ+ac6C3HtSLeoe9JrZbbjuC14tYVN63B+wApU6Uwkvy8JcBBLduJSb0hAjtIv2xM8J2FuGudnF9hg3zApoyAhKyv0uW3Pa8HqyuaRYgKVHxrAvbxsNLQR3S1TaTmlHNK7ZN7Wm5c0itcjRIOI/LnziUmAuPcyrPzCeqXKjCuY8E9SfOCcQNJyTF2WiUhveryBBjWAXp8l98jK8PQeRcwwC08z1S6FI9LuQCMDUJ7Zj+sCcJGVCXfsRSJmprUtT6V7Kn0ut4E58VTqMastttG6OFXDWBPaCPoZrYYuUtvsbKfZo7a4ubfMXQtnQRIZChcTvKjwqGJZottD0s+FH1Rr2VDyyHOod7FRApNcTNokrYulJ9v86xb
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:54:52.0049
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11b8564d-4b42-43ea-1ff1-08df5cecf62d
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008481.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9507

On 14/12/2026 4:52 pm, =C3=93scar Meg=C3=ADa L=C3=B3pez wrote:
> QXL is a paravirtual display device: the guest queues drawing commands an=
d
> waits on "release" records (dma_fences) that the host ticks when the work
> is done.  The host drains the rings only while a display client is
> attached; on an unattended VM it stops processing commands, the releases
> are never completed and every wait on them eventually times out:
>
>   [TTM] Buffer eviction failed
>
> Heavy console/X output fills video memory and keeps the guest waiting on
> those releases, freezing the display; at shutdown the same wait has no
> timeout and hangs systemd in D state.
>
> Since commit 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") the only
> kick the host gets is a single QXL_IO_NOTIFY_OOM issued when a waiter
> first enters qxl_fence_wait(), and it is never re-issued because no
> release ever completes to wake the wait queue.
>
> Do what other dma_fence implementations do: have a fallback timer that is
> started as soon as the fence is created and, when it expires, pings the
> host periodically.  A per-device delayed work is armed when a release
> fence is created; every time it expires with releases still outstanding i=
t
> notifies the host (QXL_IO_NOTIFY_OOM) and queues garbage collection --
> with flush=3Dfalse, exactly like the interrupt handler, so it cannot
> deadlock against the console owner and the worker pool (CVE-2024-36944)
> -- and rearms itself.  Once all releases complete, the work stops on its
> own.
>
> The work runs on a small dedicated ordered workqueue: system_wq is
> deprecated for driver use in recent kernels ("work func ... enqueued on
> deprecated workqueue"), and the ping must keep firing on schedule even
> when the system workqueues are saturated -- a stuck console must not
> starve the very mechanism that unstucks it.  If the allocation fails we
> fall back to system_dfl_wq.
>
> Also move the one-shot qxl_io_notify_oom() out of the wait_event
> condition: the condition is evaluated under the release_event waitqueue
> spinlock, and doing an outb there means a stalled host wedges that lock
> and with it every qxl_fence_wait() waiter.  The periodic ping lives in
> the delayed work; qxl_fence_wait() semantics are otherwise unchanged
> (including MAX_SCHEDULE_TIMEOUT waits).

I tested this patch, backported to Debian kernel 6.12.122, on an x86_64
QEMU/KVM guest with QXL. The reproducer continuously writes synthetic
kernel log output to the active virtual console to stress framebuffer
updates.

With the unpatched driver, the display froze within 128 seconds, with a
worker blocked in qxl_fence_wait() and repeated "[TTM] Buffer eviction
failed" errors.

With the patch applied, the same workload ran continuously for over 8
hours, for 5,598 iterations, without any display freezes or TTM errors.
Display interrupts continued advancing throughout the test.

Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>

>
> Fixes: 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
>  drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
>  drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
>  drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
>  4 files changed, 70 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.=
c
> index 97df9d3d6957..f1df6ae41ea8 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.c
> +++ b/drivers/gpu/drm/qxl/qxl_drv.c
> @@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
>       struct qxl_device *qdev =3D to_qxl(dev);
>       int ret;
>
> +     cancel_delayed_work_sync(&qdev->fence_ping_work);
> +
>       ret =3D drm_mode_config_helper_suspend(dev);
>       if (ret)
>               return ret;
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.h b/drivers/gpu/drm/qxl/qxl_drv.=
h
> index cc02b5f10ad9..6ab46018f136 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.h
> +++ b/drivers/gpu/drm/qxl/qxl_drv.h
> @@ -248,6 +248,9 @@ struct qxl_device {
>
>       struct work_struct gc_work;
>
> +     struct delayed_work fence_ping_work;
> +     struct workqueue_struct *fence_ping_wq;
> +
>       struct drm_property *hotplug_mode_update_property;
>       int monitors_config_width;
>       int monitors_config_height;
> @@ -405,6 +408,7 @@ struct qxl_release *qxl_release_from_id_locked(struct=
 qxl_device *qdev,
>
>  bool qxl_queue_garbage_collect(struct qxl_device *qdev, bool flush);
>  int qxl_garbage_collect(struct qxl_device *qdev);
> +void qxl_release_ping_init(struct qxl_device *qdev);
>
>  /* debugfs */
>
> diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.=
c
> index 461b7ab9ad5c..a6431c4b56c9 100644
> --- a/drivers/gpu/drm/qxl/qxl_kms.c
> +++ b/drivers/gpu/drm/qxl/qxl_kms.c
> @@ -260,6 +260,8 @@ int qxl_device_init(struct qxl_device *qdev,
>
>       INIT_WORK(&qdev->gc_work, qxl_gc_work);
>
> +     qxl_release_ping_init(qdev);
> +
>       return 0;
>
>  release_ring_free:
> @@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
>       if (!qdev->gc_work.func)
>               return;
>
> +     cancel_delayed_work_sync(&qdev->fence_ping_work);
> +     if (qdev->fence_ping_wq)
> +             destroy_workqueue(qdev->fence_ping_wq);
> +
>       for (cur_idx =3D 0; cur_idx < 3; cur_idx++) {
>               if (!qdev->current_release_bo[cur_idx])
>                       continue;
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..a21f696bf87b 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -21,6 +21,7 @@
>   */
>
>  #include <linux/delay.h>
> +#include <linux/jiffies.h>
>
>  #include <drm/drm_print.h>
>
> @@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fe=
nce *fence)
>       return "release";
>  }
>
> +/*
> + * The host (QEMU/SPICE) drains the QXL rings only while a display clien=
t
> + * is attached to the VM.  On an unattended VM it stops processing
> + * commands, so releases are never completed and every fence wait
> + * eventually times out with "[TTM] Buffer eviction failed".  Ping the
> + * host periodically while release fences are pending so it keeps draini=
ng
> + * the rings and completing them.
> + */
> +static void qxl_release_ping_queue(struct qxl_device *qdev)
> +{
> +     struct workqueue_struct *wq =3D qdev->fence_ping_wq ?: system_dfl_w=
q;
> +
> +     mod_delayed_work(wq, &qdev->fence_ping_work,
> +                                     msecs_to_jiffies(100));
> +}
> +
> +static void qxl_fence_ping_work(struct work_struct *work)
> +{
> +     struct qxl_device *qdev =3D container_of(to_delayed_work(work),
> +                        struct qxl_device, fence_ping_work);
> +
> +     if (!atomic_read(&qdev->release_count))
> +             return;
> +
> +     /*
> +      * Kick the host so it processes the rings and completes releases,
> +      * and queue garbage collection to free them and signal the fences.
> +      *
> +      * The GC work is queued with flush=3Dfalse on purpose: flushing he=
re
> +      * could deadlock against the console owner and the worker pool
> +      * (see CVE-2024-36944).  This matches what the interrupt handler
> +      * already does.
> +      */
> +     qxl_io_notify_oom(qdev);
> +     qxl_queue_garbage_collect(qdev, false);
> +
> +     qxl_release_ping_queue(qdev);
> +}
> +
> +void qxl_release_ping_init(struct qxl_device *qdev)
> +{
> +     qdev->fence_ping_wq =3D alloc_ordered_workqueue("qxl-fence-ping", 0=
);
> +     INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
> +}
> +
>  static long qxl_fence_wait(struct dma_fence *fence, bool intr,
>                          signed long timeout)
>  {
> @@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, =
bool intr,
>       qdev =3D container_of(fence->extern_lock, struct qxl_device,
>                           release_lock);
>
> +     /*
> +      * Notify the host before waiting, outside any lock: the condition
> +      * is evaluated under the release_event waitqueue lock with
> +      * interrupts disabled, and an outb to a wedged host must not happe=
n
> +      * there.
> +      */
> +     qxl_io_notify_oom(qdev);
> +
>       if (!wait_event_timeout(qdev->release_event,
> -                             (dma_fence_is_signaled(fence) ||
> -                              (qxl_io_notify_oom(qdev), 0)),
> -                             timeout))
> +                                                     dma_fence_is_signal=
ed(fence),
> +                                                     timeout))
>               return 0;
>
>       cur =3D jiffies;
> @@ -433,6 +486,8 @@ void qxl_release_fence_buffer_objects(struct qxl_rele=
ase *release)
>                      release->id | 0xf0000000, release->base.seqno);
>       trace_dma_fence_emit(&release->base);
>
> +     qxl_release_ping_queue(qdev);
> +
>       list_for_each_entry(entry, &release->bos, list) {
>               bo =3D entry->bo;
>


--
Thanks,
Usama
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.

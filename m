Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242967;
	b=5NRyXGCutfhixCLyQR7Q8KrgaLweu9uv2HpMDlyGnVKXm5ZJpTu7TUgmNn+66fDasI8P
	 uPscafyy1Y8XbwZivCsbhTWJ6FMBOFoZzVguXSVxRt/XuHiraZEqJe+q1xZa6nqRm81yR
	 HFw3SiEBff7wpi8Xz9oEBAk4dVDDJkF8Qm74qPM41ecxX54ppRMaa4Vj97WIxA+yJczlc
	 bOrnFlsqdkcfdtVEQbSf7v0QNUbXXpTUYnX7V+d3YDv/fz2NQk7ov7xqeWDpZne/+lsuc
	 0zl8CIJt8g4clpnnrQUz3S2TX8hD5W1b0HZ+1OTElO1z2r5xyc54unvn7poi1QRJ9uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242967;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ubR9T/HpGkn0Aw39ey9xjFf1KtHCkyoqyzFmS5LkdDA=;
	b=B9/WN3XfSv9Pd0Hh4LG5PvmqirNi34gTr9L1PByn21qR88ZPftVYXNq27ogjdItVP093
	 HNTvlz/+DTu7cY/kPvLeSI+mirzFvcBZ3jDRSEQW0dsb8j1HtXglQEfzhQhGDjuPpDeXg
	 Xn/IfhBCV0CpedPyktruB1CDKu2QwzroXmfYbPGqEZ8mPNL9Iq3yY2JOl7gt2vhWYv1/C
	 0XsGt+muztYnegOJjf0h4xkJBTRrAhkN/HJqaq1TFecipsjpYl6w2hyaU/+yBAYYEfObO
	 a7O+ETyKYCxDqdXRm0h/toX2R91WMgTJno8MylAjNu7IJylAIkp3q4sXlpLUpFtf0Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ciy0Xl0A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011038.outbound.protection.outlook.com [52.103.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA8E606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ciy0Xl0A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjNz0kCvdmK5nll8/EZSXilnHywPqSb6ox3hIXWJ4y6pYOjClg75Rn5DYnHJG4CXcQ9ZGV59xNnFHM6ntv2KMbLmjK0jF2JsEapj8nU5eQY8ECufqsMqdjrROci1GnhVsfgSmpHXOiajlZFr9nLFJbrD6pi6DjtdBy1bVIs6HSfdpTA1URC2hHER7V64usXk3+5+r6R5Jd+/if9tJlIozEr0G4q+drctgZb8UvJyXrH03SkLvbjUvzLbxzYmrVKZOm55QP9TpbDyonIVpG3yHu4xuqsQ4Fped8lkWqcZtqg97jVuukwDLrF7ztbWhqlde07WMvQtQ1OgcGpq6sK9PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubR9T/HpGkn0Aw39ey9xjFf1KtHCkyoqyzFmS5LkdDA=;
 b=Jzr3oN+L/CE7E0yqwGDCZx3BxRiU8cvC3+pwOv1nSI9khTQt6qK7gGqW53IpVlrTdqwnZvoqxz4DWRGcq9lKzIKhDy/Mhom/ul06VqoCl+e/E+YzrkgmCMxizk7Hsr7LHDa7d8wLeqzv4bbzNn75xlgNyQ/3y3zmuPyHgRc0AIUykrLL1pMRQwXwru7lxZDgVG4YOp4ggwk7daVfPj1gQthhVsUG1b6VY+Rv4d6zgk9cZQwihD+k86x7dhzKSFY/t/HfqIr3nqegwxHdh/R40ZwuMEERgEIGLe4OQZ1BBKnyyyDCBcz+qFuXgUIEDxIokwiryhTWa9b7STNl9NO/tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubR9T/HpGkn0Aw39ey9xjFf1KtHCkyoqyzFmS5LkdDA=;
 b=ciy0Xl0A/fyJnqgpYn5trM3L4/vR9wIRZjXAg4U2oh+m48FBHAECA6Gy6vLnckoQ5paSYx+CMtakglJSVUHW2Gl4m6Azq3GCQlH3gFRCgFXSeSLbnpRQdqLSAH4KX+VHEvIAQ8iJw9ozbAqSfoXZtkKZPEnKn3XX1mzlHIJlbmbi/fw607/nNJthpH2cKHOpgGZ8IIkQLsYVCADx9xHkzZy7p6+zdmEywjL9FynbyxernqqjreCO4qZ3L5AFOCZt3Dg55uJ6eh6BuSen7VlRFu0r+TuhkyKruHYsduMWZLks5NDUAuU1b3V4x4tvZmHej+nWKk1k23/7KZLqnQLU1w==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB14538.jpnprd01.prod.outlook.com (2603:1096:405:239::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 10:09:21 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 10:09:18 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v2]_virtio=5Fnet:_fix_teardown_and_?=
	=?us-ascii?Q?queue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025192335F03B3E03AA14311E7502@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <sashiko-bot@kernel.org>
Cc: <virtualization@lists.linux.dev>, 
	"Michael S. Tsirkin" <mst@redhat.com>, 
	"Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <sashiko-outbox-267912@kernel.org>
References: <sashiko-outbox-267912@kernel.org>
Date: Mon, 14 Dec 2026 10:09:13 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0012.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::16) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <0546dee5-5950-4322-aa91-b03f5b7bfb82@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB14538:EE_
X-MS-Office365-Filtering-Correlation-Id: 4889b4a2-5183-4d5d-a36a-08df59ca5069
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|5072599009|25031999004|22091999003|23021999003|15080799012|6090799003|4140399003|24021099003|55001999006|19110799012|8060799015|51005399006|25010399006|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MFJHejRleTZHQWt3eDZ6UThCZUlxL3M0ZVN3S1MwOUtCMndOWXNBczVEZmR6?=
 =?utf-8?B?SDVoTitOSEdldEl4aTZ1WHJ1V3lXRGE5WjFZejFGWDhWRGYzS2FvakFJd2JJ?=
 =?utf-8?B?b0NZZmFBWllWRlBuR2dVNkJRZGk5TGZZZ0tXQVhiU3NTTUJRNzVzcU1sd2h0?=
 =?utf-8?B?Q2U2ZDFyU04zc2lSL1V4dGhjckp5QnA3Uk5Dd1dHbFFyVkE0aE1wNDRZZ3Nr?=
 =?utf-8?B?L1NuM0lUdzY1ZlhieFlUUk1kU3hIRTNPVGd2QmFva09DckdIMUJJY283UXpV?=
 =?utf-8?B?RXlmKzY3YVVGR1R0NlZLa0FoNDdYN1RSWG9PNFIwbkwzZDVCNlNvQzV3VC9W?=
 =?utf-8?B?MVlyRllOTThKbE1MOFQ4U0tJK2Y1NjY1VCtUcHpyUW5nY1R5WWNZb1FieEky?=
 =?utf-8?B?aXBoM2hhdGVLUmF5TmNqVllNWkkxcDZDdmVha3NHTC9XanpWWGcvcmIvcVZo?=
 =?utf-8?B?aG01SnRFNTArMXYxTjFKWk9uL2QxRnJOYzdPK0ozY0thZmEvSkwyWkRYTEFu?=
 =?utf-8?B?UmxyYXgwQW5uUzZPckpGbVhYZzZzTG9XVnVCNkxWM0Q0Ryt2RFk1Wmh0eXVx?=
 =?utf-8?B?Y0VNRlc1MVhBdWFqODAwSGtnaTQwY29jbG9NbzQ1OVFDYi9SWjgwZ3NpYWhs?=
 =?utf-8?B?NWJrTjNGdlRhN3ZsYWUrSjRrbEt0TUlxOXNEaFdVaGJBNFhYZWlNZFNXRzJm?=
 =?utf-8?B?VVB4ZlNVWlIrUzJKMlltNjlDaGovdCs4WkdtNVdZalRveUszekwvUUtzb0hW?=
 =?utf-8?B?N0h6US9uT2FoNDNxQzVtUWlMamtTa3FUQjEzRmd2MHFJMEU4VGZnZkhxZmlk?=
 =?utf-8?B?TS9YZVduRnF3bnV1L3g2QnBqYVQ1dGEyYnZsVjhFWmx2UzVsNmFESVQ3M01J?=
 =?utf-8?B?c1JqcUZRMVFyUkxMZVRMYUtGZWVoRXlhekNkQktUc3JLRHJrZVFDbWRkd1NG?=
 =?utf-8?B?NWlwODkyeEpkUnI0dHdhb3U0aWRLS2M1TWt1M0d2VnBxMzQzcTllNkNKTi9j?=
 =?utf-8?B?eS9RRnorY0tQVGRPc1BvYmF5SVpXREtBUHZvMGd0TkNOQTJwL1VHSXgrbjZy?=
 =?utf-8?B?NThmS044UU43a1Y1T3pyVCtHdE9xUytRZm5WdFpWTVFxM1dWdVlwUzhIRmpT?=
 =?utf-8?B?MjBpKytHU3NadFNMQlZyMkpMRldnWWxnMXU1QVozNmhNL0p6cVRrOHNCT3RL?=
 =?utf-8?B?NERwSjFVQkdVTTZtRWdZU3p4Z0UxMm11L3djaGV6cE56bHpPVjhVOEN3cnVt?=
 =?utf-8?B?aG1mK2Q3bCtKdmJRTllyYWlLMkVzR0lMd3dTbkhGaUwyQ0RhMVMrUk8rblJW?=
 =?utf-8?B?U1Z0YzFINjBKMXppYjZKS3NVeGtyK1NuSXZUaktqSWF1Z01nZXRoWFg0WEVt?=
 =?utf-8?B?c2NrNTlSTHcwRHd4dUNYTjNURDdmYzhZUk4xNUczWHN4VGFmVVhkemZTT3VS?=
 =?utf-8?B?UGxZbEFMWE4veWd2N3VtcVlQUjRMRHUxYmhjdW9RPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SzNQNlAxUXdyWjdtQk5vNldOUXVpUzJhczdWTStzbDJkdDQyVHRqSHhSM2xP?=
 =?utf-8?B?Y0l6V3dOWFJva0RLZEpVeFpETmlaVVZJb1E1alJJdVR6RUdpczBIbzZPWlJp?=
 =?utf-8?B?WUFaVGh5YW1ISGF2RFVhM1RWdC85ckxxOEVZb2R5SjAzbXEvUTJncWlkazha?=
 =?utf-8?B?eFloTDRzZFdZL3F3YlRuWmw0b1BZa3JCeitqRWRMZlgxNHZXcmhQMGhRbUZD?=
 =?utf-8?B?N1Jma2FnWnJkYXpsN1JLY3d6d2VsVXFVUGUvT2k0OGpGdnVxd2VlRkk4M2gz?=
 =?utf-8?B?eFFka08rSzRYWmJFM2lobGFOUFJmZ3h0ODBWSzZWK3hzb0gyb0hoL1YwTFZq?=
 =?utf-8?B?VkZhNzMyVysrY3YyWDVNUyt0a3Jkd2ZGdlNWNmd3RFh1aW9nWGk0K21XTUph?=
 =?utf-8?B?MFVGejVQeXY0Z055STVLUTFSYmlDbHNwYkdVa3dieTY1aGtHUW1ZMVM1WDRN?=
 =?utf-8?B?Zk9kTUUxRk05czZyQ29MRURUSW53aU03L25JRlhLOUpQbkRQZ1JmK3puM2lk?=
 =?utf-8?B?MmQxM3NuSmNnR0N2WVRJazBGbUFTTE9sc1FqbzNWZzZUV0FwZU1CY01leVlJ?=
 =?utf-8?B?cHM0MUlwaVFMNnlabGxlcEZoOXNlc1FmdHN5RGZBYjd4Q3FuRk01ZG1BSGk2?=
 =?utf-8?B?cTVyak1SeEd0Y1pmZEdvQTZ4Q0xUeUtkdTNtdnBTWVBWZndxa0R5NG9oZmlu?=
 =?utf-8?B?UjduU3VVbmFpTzRYL0c1S2FuVGFNcktud25SL28vcVRTbjU4UTJHTE1wOW5i?=
 =?utf-8?B?YUQ4dERvMDdXWE9DL3J2b0wrVHQ4azlhTmlaL05pcnl6SlFGVXFIRFh5bEsz?=
 =?utf-8?B?aWV4K3FCNlFZRHdaSXNHbS9MRUV5SzZ0NVczQjl3ZzN3QWdUYjVBbDNyaERC?=
 =?utf-8?B?NlVsNVlZSHpxNmRqVmJBWXNZRFQ2NmcvcjFTMmhJbTBHa1hoSGJFNk8wT0xi?=
 =?utf-8?B?YXNmcFRETDRYdW9IazVwZDFHS1IyeEVCYjh3Z2R6dFdhNUpBbkhueE5PZUQw?=
 =?utf-8?B?cWYyZ2RUeDVmWG9uODNGVmo4M3V4bngyY29NcDVWRnpFM3BTVm5lUzBDbE9L?=
 =?utf-8?B?dFQ1d0tkbTR2WFBxcFd2NHRmS2tINkxqK0IrcjRxQjA4Z2dIQ2xSeFZYd25q?=
 =?utf-8?B?WVBNRTJMUWVGRCtrb0ZoQjNiYS84UjJMcGV3cnJsUTRRMU4ycFlzZWk1LzZj?=
 =?utf-8?B?TzNVemlEV0ZDTmxHSk4rMC9zL1pqZ0RZai9YR05jK1RjTUdMWjEzSDNrblNG?=
 =?utf-8?B?TW9ucWdiVzNWbzBwdlQreHlXSUdUajNwVFBtcjVHcVNybkhITTF0c3dzM0g3?=
 =?utf-8?B?eDQ4SDVBS2dMZ0k4Nmp4WExxQnZlUjRMUWdCL3hBdmF4RXJaVXZXUEhQZ0pW?=
 =?utf-8?B?U29leUkzVFFLcmM0ekkwS3Z3VmFsdWR5bU0wSWFuTkJqVENuTUFMeWYyWXJo?=
 =?utf-8?B?RWd5dlRvNTYxbGt1QW4xaTU3aDFIZytaYldBYklGeDY0cmVhSXFCVUVKY3Rh?=
 =?utf-8?B?d1g4OXZNdjVkK05yVGh3UVdibnhmVFFzVzNBOGlHQThjaXozZ3Z5dFRWbEhL?=
 =?utf-8?B?Sm9OcUcrK0ZtYk9MbEdnbVVIdGhPZU51ZXBmNW1aN2s3bUFFRzI5eTdET01z?=
 =?utf-8?B?M2dyUDAyMGhuVXZYUkFiRVppQW5kcExxQ0tiMVFkNmVrR2JjQWkwOVlwb2VQ?=
 =?utf-8?B?dU5XSUxpczJYc3AxcHZXQ056UkVHNVZzdzBuSDZ0ZFhudkFsK1c4aEk2US9N?=
 =?utf-8?B?eHE4TUdQWFI1L0dEQ0g3blNDbzRMbEp0MGJvckw1cTg5U0JzTjluTWo3eGRW?=
 =?utf-8?B?NE9qQTk3TVpRblloVVN0QzRUdWN1bGVBNTlIbDJHYVoyZlptYjdvZWdGMXB2?=
 =?utf-8?B?S01adWNEYVJrUE5OYlk0M1NuN1hoZGpSVnBNNzZIbTdMNWc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 4889b4a2-5183-4d5d-a36a-08df59ca5069
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:09:18.2756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14538

Can't agree.

The first three can't happen: user tasks are frozen while freeze()
and restore() run.

The last two are the old XDP/XSK hibernation issues from the notes,
not for this patch.


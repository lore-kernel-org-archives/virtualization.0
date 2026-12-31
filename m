Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798698115;
	b=NLFuKyK5EtbbhJLu06w28ksxNH59kNA7E8E8ls94iCl8gBDl4pLv1umCmWLD3ZHLwb21
	 KWjNmw6fRW+TKbueTd4BR7d0CIVZkXqXDxNBgSs2Yz5adiJps0Fndxs2ZRpGNAo25DJ8E
	 7Qq8MJ/OzMlY6f7LP5V8U03F/JfnqDrFYp6tEb0DtsHQilbRLVhMGBXQS83MjkZsjfEXq
	 Xgq1fPRHdr4m9sd2PV4ok0h9KEcXBWtPmoAV+nsPLOs9TzPzgMyZTP87NfXcex4K4znnc
	 29/HY4EYLrp7gZie+nqITIa/bXhrF1F7PR8sZk8bYGEkjRC5/hOfpbcLsJ+4jEcDvlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=7vsbOWCmnAagXFowMGFgNh1MQhsRDA6tV8ECyIZtRVA=;
	b=Pg7OTWeUPAbrJuYv+7Yw/GzceOf7gzATD77v1jCjEMDwmfd1HhFzFpxyKJW4QSsjDh9S
	 yjteAC7/xhm7Oy9tpfB1RaOExCPUBXmMXLdiDGuoe1vZxm25hSBuK1T8gnG5G36WRkiId
	 V67hYObDf2FLaZ5us3fApkb5+GKTUp2ApEya4xThqSwquuifhFp9lKheilVVo5Wmlfaix
	 o2yafFfjbFj72fLpz6UChU7Xqw4sggJJagDzZ2xLQq9hAOadQr1p31wbKU0JqFsxH5kP3
	 wruqZhOLAklxqk5e5MZFnwp/JdT/IRUZ0ifqcJrPq5XeWVH2hf6yzNO9CiXbUTvQcKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TAuRcqxc;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EHWi1+LJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC3F606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 06:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TAuRcqxc;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EHWi1+LJ
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV4j1Ju3095085;
	Thu, 31 Dec 2026 06:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7vsbOWCmnAagXFowMGFgNh1MQhsRDA6tV8ECyIZtRVA=; b=
	TAuRcqxcYvTtp5VXI0KS3m2lZNL8ql/Nzt6exeRwTSWp4dqR13sJxR4vswxzyiN7
	d+bXO2SGMt0yFYgWHiVHDVGbdF8bn3SERY42YfmsRY6jDeZOEU+oYYMKdZaMYMU0
	vzRteIOyvLlMafViGlHRSmtxofIIO189tXm4Rm5EYWcr3NPV3Xil13bWBGau3213
	T5TaYDx+MoGsZITCmjMqF/lULMgl7aFpEg6e86oX5hHygYkIcfHZ9+KqH/vG1fvv
	WzTHIDRO1gjmiDB5VPOMOn3x+JD8GdhdKazFDUAhBfP2xGqTkMXJip6jkjGLDQs4
	vk/As5reA9g3e3h7un56Xg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4g9casr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 06:21:46 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5wg0M3366354;
	Thu, 31 Dec 2026 06:21:46 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010070.outbound.protection.outlook.com [52.101.85.70])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jwcn0dgqs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 06:21:46 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V8ropLWCqB33n82gXIeFLYfGYHKw/cydnlxWFSa+Uz/21ud7S8vz3Qv2NJdr5zUNEFtE5QmASGufPCdYxEBtTh2TFp7XDY64RSBTTe86XhQfXYqeK4UzyMlUneQmwo53UweDJH0is9glgZrSOBNBBQuMpPtfytEqIT4gwxcvQXaRiFlKg9gtXsNmiznaNvyOn+rZY/rvMYWAfTddKBeehwIw+ZM1+N6rWyNfKizZmvHINC6E+oWmNzhyRzaEbrRw4bnVjBAsFcqlL6XX6zUCPzPN3vtPj0tKhaXgNb4mqUnnLSimoDmc1z/zODy15eMy88sk1e1eC3CBQCYRusMP+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7vsbOWCmnAagXFowMGFgNh1MQhsRDA6tV8ECyIZtRVA=;
 b=ZSh08Th55HebS/B+FzC4PXwC3p67C3eZObIqKBPf7DJa3RexmHf9hNv+eH6m9GYVnVoxSwhzBNDDPYjuKuu3C4SMgt/UsOZ6iX/7SHWQspIOEi7LuOjQ7tw5fTIQChuvlpviwQJw1/tloWDCvGG08YS0ZKd9M8Kx2ehExtZ+5qWay5Vx00a1RS+l2SM6NRM4pohW7oV/5GHSNUxg9+7wXBoRicQmuoTGMZwwijWOdguGW0oz2hQni4eF2+EzMraEIf7NoWbGTyZiTMT3irnmErpTyUwgRsFc+17sCPKOuLyVIlZ2ChA+q8zEnuoqhMfXHHFkqpP/RR6NAWRUeSquwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7vsbOWCmnAagXFowMGFgNh1MQhsRDA6tV8ECyIZtRVA=;
 b=EHWi1+LJO8vdR3hz/WuvD79XCL8Gm+kbcf4nAnKk2yIcvyij1KAvLy0/8Pz2LnXNPtOhA3IxCA4BbWpRZoyg5Fad8Zmc0B7SsTo94B2Al6sO6C2r5AZujYUy38zU4BUPo+7V1it/qxCOP11C7U41vXD7wN35ghQgMWD7zBQBz+g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by SA2PR10MB4795.namprd10.prod.outlook.com (2603:10b6:806:11d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 06:21:41 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%5]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 06:21:41 +0000
Message-ID: <c71859b1-88bd-49e8-b0e7-32b5b3457955@oracle.com>
Date: Thu, 31 Dec 2026 11:51:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 net] selftests: virtio_net: fail on MAC assignment type
 read errors
To: netdev-bot+sashiko@kernel.org
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        shuah@kernel.org, jiri@resnulli.us, petrm@nvidia.com,
        netdev@vger.kernel.org, virtualization@lists.linux.dev,
        linux-kselftest@vger.kernel.org
References: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
 <179866328965.2435140.129966516860999937@kernel.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <179866328965.2435140.129966516860999937@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM0P309CA0025.EURP309.PROD.OUTLOOK.COM
 (2603:10a6:20b:28f::10) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|SA2PR10MB4795:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bcf99ed-fb9a-444a-e403-08df67065576
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|261021135927099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261009223027099003|6133799003|4143699003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6+uCvcCzPf90Fd9XWBhxePy6/6fnG1EMbpUKO5rMoDTSdbyasoVX70N5Zm1taL0F7BfaZRQuNzxotBGlMDJoUP7Jzk21ZUzurmPs36N10eh0I7dR1pGmYbuOmhEE9eQHGtCL+wOU+xzKSIp5sRTufX4k1cEMu0yF8LneO7imVqu/YbsWO9pJWxhSgaTo/gtGf7LiEkBgt5ra6vvJNbSt9XQBjMsG4cE+pfPqh44kLhwHE4V/O5uN/XgEyvky383OLYkdSlYsx68oBq9v055oMpVsVidVDWW7IbLtQ4Z0sxaeEBMhjlJDdFOqZyyvcY8UVA7/qGhPBeCMj2FaGPErUu1tGpx6TxayjO73Xm0mc9z13dlnkxioxFgE4pjOVJuAXf9gsixC150lefyyh7NNdu+2Jk4Suqw7N1MwDaO6RdXjLfVVv6CnYW4Wva84gPxPP+9brRHNcMdvDuvohO2FqCc77YKo+UoDtD/q/I5eYtSXalNSaUKxNYlxiTWIvrKWAvH7QDhIjHUJ8o7Q64O6MNsK21rSHEcAy/LlRcyCfNAltzZEjNjttKwf+lf/yedkv7oATRb8vCcXvAt7lkPxlLGYhU7mlo4FF9sBdmEJdrs2Edbd7wfI/6Ne8+d8jIS7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnhuSmVTVkhrY1dXaWVzdEM0dlk2cmhCNzFzVHpTVVIwdnJIZ3B4NW1ySHZv?=
 =?utf-8?B?R2NubEFUK05JSkd0WkhDbDRsemRIc3dDU0lUcWo0Q0xOVFBlSDdiOWhGNjBy?=
 =?utf-8?B?YUNJbDA4YytGMDRrQUJJREtYa0UzQ1JTQjlxNjVCWVE2c2k0Qk5TWnZXbGsw?=
 =?utf-8?B?V3prbGUzaEtVZW9LV2w4OEFNYXFGRFlOVnBzcUJoVFczejhlMkZnSGtRZTFh?=
 =?utf-8?B?QUt2dkJtS3Rhdk1ORWdiMjVndEMvOFJPK3Qrd0Y0RkFTSW5JK3Fva2ZwRFdL?=
 =?utf-8?B?OEcwUkIyOC9tcko5Zk5VSS9qdkhXOVZieEY3d094alMyS3U2RHFQK0craUk3?=
 =?utf-8?B?V0F4U3NncXRMaSswQmxyS0VnZC81VTlPZTc5d0NBc3J0OTFkbllPOTJJRk9s?=
 =?utf-8?B?ajlEZ0ZGeWUxSnlRc0lKa1NpY1JNU3hqV2FxU2lWUjViR3ZHTUluY3liS2Ew?=
 =?utf-8?B?WDRwYkRBRVZZVHNNWDN3Mnp2bkpITmZzM2lTNnkwclZraEI1Zno0UlZGZjk0?=
 =?utf-8?B?Z2xaU1RDdnFnekxmcG1KRUZUcktQNkRyc3BsK01GQmlHdkoyMmpCVDNLanRJ?=
 =?utf-8?B?WHFmTUhYdjY5dFdGZ0k5VHN6bFNjZkQvbkZhc1krOW9veHdsUmd3NlV1UmhK?=
 =?utf-8?B?S3ZxZ1V5T3NZK1dnMzQ0ampmWFFBTTNtdHZra0xrVmtWcjVIeDBaOVgvQmZZ?=
 =?utf-8?B?cFlqenZlODNmQS9IV09QTW1nL0RxTmhtL3hmcjFQRmlOQ1VieW9yOE1aSHU2?=
 =?utf-8?B?bllaRGV4R3J0UFVvcnpIdXZCS3JlMHdZQmdUeXI3UmF1N1pVK21kTE53WkE0?=
 =?utf-8?B?WjhwSzFMKzJIKys3TDB1dkltT25sY2tPMmRhQ1pNVjZFeTBpTFlKZUU3bUxL?=
 =?utf-8?B?bUxPcEJhY0oxbUE1RzdSOGd0alExeXZuSHB0a1VzYTFPNE5LWVhabVRPaFVu?=
 =?utf-8?B?UlFLMlFqNHZTam1NSUJxRlg3elc4V3pWelhHT2hDSUNsTTNRRTdla1Vxc1FE?=
 =?utf-8?B?Wlh1eHdMQVozMkZmUUprYVVFbGMzaWkrL2c5UG5GMkZSUHJaOFdFTUJFR0Ev?=
 =?utf-8?B?OWdpZGkvaWo3anZpWHk0L2NiOFptWTJGSnplQUh5VlM4aG9sZC9EcElRbmx3?=
 =?utf-8?B?Y3QyZXlWc25CK0JkR083RFhMUUgvU3IyNnBBWkJuRm5raGlQSStGcGlyVUds?=
 =?utf-8?B?SXg3Q25iWFNsM1M4cmQrVlBqNjJXSUpPbzB2NlJSNXBiekFBVVBCaGR6WDc0?=
 =?utf-8?B?MUc4cGhJaWdueUNpM1N6dWpodGlTOWpFNnE0TFQ2WHhWVTd3SzhJTzRTaWU3?=
 =?utf-8?B?cmpsTFhnUjNrNGx0Zk1yejY2eFB6TDJkY0VZUTFZbzlZTjdCdlJHczk1KzFx?=
 =?utf-8?B?UURPMEpzcXhYYm5tdHE4YmFaelV5cmY4YmRNNGw1MzlWZ2IrMzdZUTF3eWFr?=
 =?utf-8?B?aHRPd1FMNWlnbHZpbjBWckw1Sm9NM28zc2VhVUdFTUZBUTlVNWtXQlAyQ2JD?=
 =?utf-8?B?U2NIMUFXT1pDdGtEdzRKamJNZ01SQ1lnVEZCQXA4K0Q2eDBRYzMxM0ZIVjQ3?=
 =?utf-8?B?U1FtTjlwVWZDeDd3bkpOeTZwbFpmTE8yelA1c2Z5d0JTaXZXcGtCVE1xaGk2?=
 =?utf-8?B?VXdtWWRBSkp6cHRFSWtoNnNFWHlsQWtkWUJFaDRLYUhDS0Ezc0lETTFPZHla?=
 =?utf-8?B?Z0doajlQb3FpaWwyQmtES3hKS2xWdXNHOVpSU1ZtYkdwL2diWFMwc3hOU2tC?=
 =?utf-8?B?MVZQaXZhSUllWUxsTjhIWUQ2Yzc0K0RZc3JEVEs1Z0thRGVrTzFqR0pnb2dy?=
 =?utf-8?B?YVhoS2ozVXBtRVo3dUdoRFp4Kzdnem1CODNoWVZnQUUrWnMxbDhMQVE2Qyth?=
 =?utf-8?B?Y1l1eFNtZlQ4Z3liVStqdHk1cjhnbXZUQk40a2owWWZ5UTdMMVpoUlVJVWVD?=
 =?utf-8?B?dDN4L3plMU8wL0tNT3p5elVyUEtHbVhEREUxOURSSTJXVG9Qc2VWSTZzUVVp?=
 =?utf-8?B?NmFvdE1rcHpkU1RKMFdIMFZaVnFNZkpoclhtZ2pXKzErYmNjSitHaE95RjBw?=
 =?utf-8?B?MFltVW1FTzdWTzNMWDFJYlc2dFJJOGY3SWRZZEpqaCtUdGJ5bkZtZ2FHSm41?=
 =?utf-8?B?b1NFM2E2eG9VcHBJb1RWS2tLVGRKTEdDVTVjVkQvSHprU0U3N1ZrQllHNVNB?=
 =?utf-8?B?aXB0S3BLZ2ZVQlBneGZKd0hDcEVwME00dlVCOXZoT09ZMU1UaXk3M1ZxVmtD?=
 =?utf-8?B?dHV6aGZyRS9LaDZRbml5OTRLdnZqUm9paUZtSmw3V2d2RWNkRkRlRVVLUis5?=
 =?utf-8?B?MzJDclNSblpKRW5GenZkVUhKZ2NMWnluZHZGR0srNCtXaW5DaG9DcU1hSWRF?=
 =?utf-8?Q?2saoTSY6e6URql3sy1jAQcJG37eqQzih8GXka?=
X-Exchange-RoutingPolicyChecked:
	oJ9lHc5KtfoYAEpVU/8M9Ov3LaHDc2DMEqoPiUF2IEdCY02sUXBJoaPFRpKQaggebmsK6kWXSByzgwvS8gflVTZwtYXzLQOLcwx8GiQ/fJYq4o8OCyk8ZkFDyBkB/ympE+N1v2GWnzTOlf7K3jjcwlcGkrkPidVtMTFUsX/AIaTldFarpslm0XEbF8UWLUfzTKzXQOLRao17xj6oFW0Xl1QKnsOxSlP2e2hRob6BzXGH66xNhPyYNKIZLma6q/gqkYjNFqAaF1fakPCmmMnymG74QWTtcelfww1av5CeKnOHV+pRDf/eWJ68yLuVwb99mUM/u3pB7GjnQ85bVq5lOA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Q3muFCWzrIMklF32HBwdEb5Kb+2r/Zb5TdSJ587NOePK9s0KX+W0wrfcvv5DmcAWzohWsSFq/Fqad2s0QkYimtVCMWyY2ow18K6BzfrENokXlia7nX2zFK88LMsoU+ohusWLiOFP3w1dKdzwNtmjr9QkdBQSTAhXIm1A7DlLDgTrnI5aROztXsauPcGGw3DsfrgShqa4gXVtTRC5I3Q1gkV7qHaujLiCEwH6+QapbAIVHZSIOK8Xhfo/jxlkIub9iLDcbQuOx6ChYYMYFhDObcLsxPJ/KwrVkN4c3fGB0b/BjTdSwDOFMMm0GBtTSk+VcwnpwWP3fdMuFY79qYC/Bnw7BM60FHFZ0peYAD/a7oVn6s8qeF1/3t67WDT/MAizbjG5lV/+XAvey1f1i8AGMZJIyIKkSlc9RHYKCmNmzzLR74fOe1AZRyAboJlZBog1OTPTQDXWhfY9s7fBCBeTCBma+/rZQGoVXCS2GUXeLG7dlK30hHhcGqYUjnGaSuCtvY0zRFxIAMhGJYSoiBxxZhb9nmUI1aDgSkGiVNoNv/UElrhtWHLXTjUXuJWae/2JMvjo6QlAi//dH+heKwkeMjVTKupfj1g9qaSV5+ZQfzY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bcf99ed-fb9a-444a-e403-08df67065576
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:21:41.3756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nINX/qHualCmpknvM2PaouSUzeoksbf3KAln+csQd/MSF5HjxS5AL6jBl0mvQI8IKh+j1XFN8UwfNlt4C2i/A57cmdiE7rEcgZMbbjfclB9jxO1acZxHWsG45CNx/yXI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4795
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 mlxscore=0 adultscore=0 mlxlogscore=999 lowpriorityscore=0
 suspectscore=0 malwarescore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612310025
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyNSBTYWx0ZWRfXxbFmJhiY93u2
 hzqeC6fj9rSbyJloeJvEhcOk5+kRK5wSkoQBA1K/Zln8EdyHTqjWRlVLY4ArSPbyyaueQ9znFHc
 yFMbHHvQjzKud/uQo6rovVb9AVcOf9JzRyp56odjyHRz/RhWKh3o
X-Proofpoint-GUID: 38MHmQyIDClIsu5Yoc6ha1Mz2b28Rw7f
X-Proofpoint-ORIG-GUID: 38MHmQyIDClIsu5Yoc6ha1Mz2b28Rw7f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyNSBTYWx0ZWRfXyiL3b+Oib2BI
 tYSI+PwtL00S6AHSXoM0ZVzIn+x/sJV/YbFjVOhRgKFRENJ+6h3tEknUn24NY097yzn44xmwRoi
 1cka50oPfGlT2F2nbhzGXFYLD1lhMAH9SjoE3hPrmdlaIaaJzGRaAI7Nd1jIvlLBLe6gNLOKs7v
 VkiaHkgpVlxrNT0F0s0HcKV3HdIqlmokuPt2T8AJfsCCjxxiSU7CRajwPon/g+L8oqN7Dn1uH1m
 QW0S6+0pKK0P3pIlTvyjMoIOKEUwvZUuyTz5kiWDiEQMfFA2GcFnJZOCrIHdfZpi1vWhfXGu9iH
 TRWINzmuyFV/AT+Yn1j3L+XPSz+mdeXAkfWCW0pVatSY8AGJskwJw56zp72ahG88NGG5junO+90
 5kCueAIPsRO9cwRY6xNrsYNJhZm91lApfw53ESoDnOGeu7fBWjs+t2wNTuSwd+HX7xaQgmX7PoZ
 83DQiHFOOL5lvMxOO2Q==
X-Authority-Analysis: v=2.4 cv=Dd2COftW c=1 sm=1 tr=0 ts=6b35f47a b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=VwQbUJbxAAAA:8
 a=jwVnKSMUdhIvSI7oySAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22

Hi,

On 31/12/26 2:11 am, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> New issues:
> - [Medium] The filtered checks in f_mac_test() (basic_features.sh lines
>    76-79) accept addr_assign_type 3 (NET_ADDR_SET) as evidence that…

Not really a new issue. This is gap, I will send a separate fix for it, 
nice find.

> 
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but f_mac_test()
>    in tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…

This is already fixed in a different patch. 
https://lore.kernel.org/all/179865840454.3642763.10186278266361315961.git-patchwork-notify@kernel.org/

> - [Medium] This problem wasn't introduced by this patch, but f_mac_test()
>    never waits for udev to finish processing the rebound devices.
> 

This needs to be looked at separately.

So no V3 planned as of now for this as all these issues are not new issues.


thanks,
Harshit

> --
> 
> selftests: virtio_net: fail on MAC assignment type read errors
> 
> This commit changes the filtered F_MAC check in f_mac_test() so that a
> failure to read addr_assign_type is no longer treated as success. It now
> requires a whole-line match for NET_ADDR_RANDOM (1) or NET_ADDR_SET (3), the
> latter because userspace can replace the random MAC after the rebind.
> 
>> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> index cf8cf816ed48c..e74aa056908db 100755
>> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> @@ -72,10 +72,11 @@ f_mac_test()
>>   	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
>>   	setup_prepare
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but should the second feature
> guard earlier in f_mac_test() be checking $h2 instead of $h1?
> 
> tools/testing/selftests/drivers/net/virtio_net/basic_features.sh:f_mac_test() {
>      ...
> 	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
> 	if [ $? -ne 0 ]; then
> 		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
> 		return 0
> 	fi
>      ...
> }
> 
> virtio_feature_present() only looks at the device passed as its first
> argument, so $h2 is never examined.
> 
> If only $h2 lacks VIRTIO_NET_F_MAC, virtnet_probe() calls
> eth_hw_addr_random() for it and addr_assign_type is 1. The unfiltered
> baseline check then reports a failure where a skip was intended:
> 
> 	grep -q 0 /sys/class/net/$h2/addr_assign_type
> 	check_err $? "Permanent address assign type for $h2 is not set"
> 
> Would passing $h2 to the second virtio_feature_present() call fix this?
> 
>>   
>> -	grep -q 0 /sys/class/net/$h1/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
>> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
>> +	# Userspace may replace the random MAC after the device is rebound.
>> +	grep -Eqx '1|3' /sys/class/net/$h1/addr_assign_type
>> +	check_err $? "Expected a random or userspace-set MAC address on $h1 after filtering F_MAC"
>> +	grep -Eqx '1|3' /sys/class/net/$h2/addr_assign_type
>> +	check_err $? "Expected a random or userspace-set MAC address on $h2 after filtering F_MAC"
> 
> [Severity: Medium]
> Can these two checks in f_mac_test() pass when VIRTIO_NET_F_MAC was not
> actually filtered out?
> 
> netif_set_mac_address() sets the type on every successful MAC change,
> whatever the previous type was:
> 
> net/core/dev.c:netif_set_mac_address() {
>      ...
> 	dev->addr_assign_type = NET_ADDR_SET;
>      ...
> }
> 
> So a value of 3 doesn't show whether the earlier MAC was random or permanent.
> 
> If the filter had no effect, virtnet_probe() would take the F_MAC branch and
> leave the type at 0. A userspace MAC change between the rebind and this read
> would then turn it into 3, and the test would still pass. This depends on
> timing, since a MAC change before the unfiltered baseline read would already
> fail the test there.
> 
> The previous grep for 0 with check_fail also passed on 3, so this isn't lost
> coverage.
> 
> The virtio device's sysfs features bitstring reports the negotiated features
> directly. Could the test also assert that bit 5 (VIRTIO_NET_F_MAC) is 0 after
> the rebind, and keep the addr_assign_type check alongside it?
> 
>>   
>>   	ping_do $h1 $H2_IPV4
>>   	check_err $? "Ping failed"
> 
> [Severity: Medium]
> This is a pre-existing issue, but can this ping in f_mac_test() fail
> intermittently if userspace replaces the MAC on $h2 while it is running?
> 
> The addr_assign_type check above now tolerates an asynchronous MAC change,
> but nothing waits for udev to finish with the rebound devices.
> setup_prepare() only waits for the interface names to appear:
> 
> 	virtio_device_rebind $h1
> 	virtio_device_rebind $h2
> 	wait_for_dev $h1
> 	wait_for_dev $h2
> 
> If the MAC on $h2 changes after $h1 has resolved it via ARP and before the
> ping completes, $h1 can keep sending to the old address:
> 
> arp_netdev_event()
>     NETDEV_CHANGEADDR: neigh_changeaddr() flushes entries only on the
>     device whose MAC changed
> 
> inetdev_event()
>     NETDEV_CHANGEADDR: no gratuitous ARP unless arp_notify is enabled
> 
> The test would then report "Ping failed" without a kernel defect.
> 
> Would running udevadm settle after the rebind in setup_prepare() close this
> window for udev-driven changes?
> 


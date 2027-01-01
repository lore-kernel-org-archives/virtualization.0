Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798786506;
	b=Hy/Y5FlwlDYZupXHw+RyDq19SZ3j+bsuvqJS/bOSTVvxfdFlSh4mMi8c5ZQBsqvZzjim
	 iwuEmc5HGz4kzy+Y41qJk/lqW8mxxdbteeHpe8OshiIlAKdDoY7wkUBe/wxC2zsObjqm8
	 XpyFWslIW90vhiktaZmmjYGYE4Hdh+zP2LFf/2v96PqnDe1w5ulzwQO9H2RsBP5GMJ/4S
	 mWjoCj00ffMaVufKfGRIvSvcsssSbUGLqzVdLHKTCMWmoEqSxED8w40YGD4bToUeg9a8+
	 q31VA2N7RwrvcPqJRnbGLmbBMMoWLTBzYAC6JC4N6Wduq9lze/MIYLO8yrVDxRTZY8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786506;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9nmOBdAtK+GxqX7KL80tx45juxzmHve+4zq7n9y3DYI=;
	b=dx9iQo/ww0/3KziFAMyZrktRix1k/AXKcrePJ+NfecHPOkBWh+xPB21yOCYgrhqYPiiw
	 PK8viLWak5TLgU2SwKuvJ27+bQbBSnIpv5U35Lzg9dyhzpbJDHeWsP8iPCBMYowT5rTmb
	 NjhIBXd8vg4Hy6t3gEENtDP7tgqgT5m8lpv1JXWddWM+28BwaQgGe5Cp/PBrwMSQnId/8
	 zm+YabLtCNUEqU5R1I2cqhB2ybUEwGk/E0v2z4r7azXM+BQ6gbFheDDQVDZQyUNoNMcNn
	 gS23PY0acSk6vHzGSryUDCmsremI/++hu4r9f7ohjHJbo2FHRj9RfwoWv3HuS3moM7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ZiWuIusp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.16
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010016.outbound.protection.outlook.com [52.103.66.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3FE606A684
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 06:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3FE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ZiWuIusp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vttD+yreigZUQFFnUjXKyKCX7rClfnOFrJ0DX/a+ANbgs5Sjrx9raotquRAf9nFq4FSS+Vd5JhQ5xRu6vYesMXcfWTx3OUNuMK6WLhisNJked0KTPuqFMgZ8ciePIAK5qh36b8fY02qtMhfHENSaPbBRQn4qWkVOCigXE2twEv9xZsh8fxIgp2OGWBqP2D5oWG6MAW19Ds6mnZNvYF/S+SWEHPlM5rszOLtHZUqtc0cCxiv0JFhSKarM8R7urX8cQflvAZFP2IE3kIQiKEY0CMgrx6zfJMBLIdpeETAtn0Qpi6GFqOZkol0VqAS54Hod9evjuFd93LIprSngQqQ+CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9nmOBdAtK+GxqX7KL80tx45juxzmHve+4zq7n9y3DYI=;
 b=e34vPhG+Z29d+2lmoUNWH8t7q1EJoacpalM2bX6LdOwho/TIAr4zbRYIevkcBMK+3tyIOcB7KY0rLGtrysBhIPLocOVDFtZmqQizM9o63LbjQlTTHPBlvNVG5vmH+ZxfXZNt6X/BJ1JlqRixFQzLa9iULn0bUZkC+n9vsctn2h+JNob3OW6RYe900kPAD6kSfsFUQUs7mA/7toVtpG+N+hQ7q9/71XM64HOh5F4MiVpycEcozcEyow3hcJ0tWKZsphBHA+luQpmFbF7kb5k5lSO8sI8ELfRl/VguT0HXTwWqP68OTNKZJetV2M6Z2H3GnUfMF0ljDhBJMAzICNmFJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9nmOBdAtK+GxqX7KL80tx45juxzmHve+4zq7n9y3DYI=;
 b=ZiWuIuspwb3DIYkSGYI4TbOssxmteLKCO3JpweW1aKU2Pf8VmVdCfzhUfZIUi4BZqE14NEusbOPR8GL5SKsmBraUKxN3Ty1+uz0EH4fdxJKCUC/v8Z65Vn0xkRe/V1ELfDdEftMp9+J/8xLC+Xd/q+aS6xA5e55e2onI6O+pksxUGRU2+7Rg5NdbraAIqAphPnMuEIA4nrg0mjtmPcBi1XyF7Rlc0hDxon2SxhXR8vJ2uujdj+MqOwLDzkB0DxYeonBWvSMnYHpSSzBGca9nNez3oiHDwhYgPiVO/FWyrXTnyrGhG2P/W0G2n92buOj1mSa1XnNlL8ZwCxlgB768Dw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB16165.jpnprd01.prod.outlook.com (2603:1096:604:3e4::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 06:55:01 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 06:55:01 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v3]_virtio=5Fnet:_fix_teardown_and_?=
	=?us-ascii?Q?queue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB10251ED8084EE0E73FB1C8FDBE72EA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Jiaming Fan" <fan.jiaming@hotmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Paolo Abeni" <pabeni@redhat.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>
In-Reply-To: <20261231102005.6b87517b@kernel.org>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20261230121632.6bdd9c58@kernel.org>
	<OS3PR01MB1025181BFDD3132A36DE0D733E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20261231102005.6b87517b@kernel.org>
Date: Fri, 1 Jan 2027 06:54:57 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0018.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::16) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <f7f2e7e4-b8b0-4f4c-aeaa-6f48ca0b8b3c@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB16165:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a43881e-d1d9-4f84-35d7-08df67d42806
X-MS-Exchange-SLBlob-MailProps:
	02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/tLHLp7dQZhB6J+VJ3wZYoQUKYDlq+2XF3BrUhuRqkXbcFOp+EuMF1jYmmNtDx5rbjbIl7djal89VFztTU7+ZHUcZDdqwjOBPkvmrPaAvZ+/hbhjSB4btgT7ePybvPMbKh1TNck6Yk1BtZyUWuwhG5fPguilHK3oKcR8uAnAEd62PCnJLStDh7zuCVn/HCH9r6TeQD5hkZS+frJxW8o+1JKsqLnHvd5gd5H41bBlWKTBfXSCAZXUeQ7a+qyKcq73lSOZfJhz4m1ya7E/2w8AEL7Gxu4M1V9BnerLLNBvZU4vM7WP0l+Hw1oipTZichkpm3FQtraKUM/o5/YLd80ezfQyQJ7/4+wYPAYC6eSR8hoX07t+2GFURWoTh9q3I84xHv7m3DqCdO64yityxewP+/Ib5rUXvSCcjwq+Wu949zVQdUTbH4fXbdPGpeDCDmxIVNMZI3L2g5x1EGJ0lsXko6kP865rcpFSN+n4hLTCEpHdhmgpiJTr8k2kyQS8P6lbVaJnAVnnoIuoN5ctxJp5R0Et05yBsnDMpI9OLDKDuCyh96OfuHcYn8NcNK1KsyOQ3xPn5nNZmMnUOh0xkUu3N5zrxo1Cgspxk3tCBHJM/dtIlrpkIx5pq2NBvu5LGtnWtHtVMMOUn2ciwjf8Vx377RUiiMt6KE7Zv8FG4OYE+BTUIKSMvwjD0+/kH/UoWMDdXENyNUFtz+dgh1/qivET62b7cMdiYHZe6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|5072599009|261223233016899003|51005399006|6090799003|15080799012|23021999003|22091999003|55001999006|24121999003|25031999004|24021099003|25010399006|440099028|3412199025|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?L1krWXJrUWt4bFZUNmdGMTBqVWtRRWNiWlRKaVJiN09jcTFkZ3dGNTFWMjdX?=
 =?utf-8?B?RlFDWFI5WlBDUXlnRlJXWk84TTk2SmZVSE5LelJWSUZoOHJSUlgzdlJkVlhR?=
 =?utf-8?B?dmhsMTlRWmNRQjUzM1lKQnhOdWJheDJPTWJXNEhvb0FxZkhXVlh5VG4vMlpx?=
 =?utf-8?B?RHBWWDFBTzZUTGJ2WWY0NXJCdUg5N01PWmRDTzZkajAzck1yc0FIdHp1WTdv?=
 =?utf-8?B?cnNxYVp2b052bHF1V0gyeHd1NThNWXYrUW4rQ0VzdElFUUdQdHM5TVFxdEkr?=
 =?utf-8?B?Rm5LbHRBTVl5eS9WKytZVVFyZkE5eWpOZWFKOHZrMVhxVWpoWHNtMnRDSGRM?=
 =?utf-8?B?WVZNWTdOblM3eTJTbmtmUUdnZFByeTlpQVJCVVkybW1nTyt0YzhJNVdMTVVQ?=
 =?utf-8?B?ZU5xQlFGSE9kcUlNYlU2a05ieGo3MEc1bjZmR055cmV6Mlovci9CV1poQURv?=
 =?utf-8?B?OVY2aUhCVVM3RjZZeXdtZXh4N05jZXhWY3NXZlRCM3kvREpCVGVibTNKSXMw?=
 =?utf-8?B?Wkw5ZW1tRldjc29udDlUaEJyaWtyUW1Fdm90WG13Q2p3cTdMQTZ5WFFnRnRa?=
 =?utf-8?B?MTNFWG5QdDNYVys5azVmTDF5TGp5Q3EwZmtwN2VoMXBkRGRiRUUyRVJvVTB6?=
 =?utf-8?B?N2tLVUJTcDlFWkw4WU1GQ1UwNzN3QkZaOEE2S01Qbk40YVNoNWpnS0h2eW5X?=
 =?utf-8?B?Y3FRbDhVcGVaaVFVRTA5WjFZaUppa2dVODFBTVJ2Q0VIYU43ejFxNEJ3T093?=
 =?utf-8?B?eTJ6SUZSeWtuSmplaXEvMFRMT2p2OE9Za3NFVUowR0NsNVkyeDNNUGtPSnE5?=
 =?utf-8?B?eUdjWWhsYkRHMWdvQUNPUllKUnlCUE9HRzJkYmUybEdFTnRUc2xBK3gyVGU4?=
 =?utf-8?B?NmZDc1p0V1luQWxBUDNPc3dyb2E3OUFqc3R5QlJOUTg5Y3FDL21yYmxxRkxo?=
 =?utf-8?B?NDZHUENFS1JqZVR5SGNyaTlHK3I5NUx5QUJPNEZQQ042ZUVKdk8zR0E4bG1i?=
 =?utf-8?B?bWd6WGdnbUNtOGpaUFhYOG5JVENaNnJZY1MwS2NmOE9MTHIrR3pTVGxGMWdx?=
 =?utf-8?B?VUlPUEs3alhqVkwwZkp5aS9nK2lWMkp2YXpOSzk0NVFvTVRwbXl1Y09hdity?=
 =?utf-8?B?ZnVWb3JuUldWdGw2U3hEN1d3aHVoMzVKVi9xYUhUanZDd3pxbUhkWW00VmJJ?=
 =?utf-8?B?QjZHOXJIb3RhYktOOXdIeVpVRC9ERzR1dmhrZzdDKzRTd05SZlp0VlF1SDVn?=
 =?utf-8?B?UmpZQXVyeExhbHFBV0ZXTUE2ZnFabnRjWkZjVmwrZkZuYjR6OGQzVjM0aVky?=
 =?utf-8?B?ejUvNlBVZ3lPSnJMUU91NUU5RDkyZjloVGtDTWdMaHdyNytQZFhOOXRaUmlB?=
 =?utf-8?B?ZEJwUkUyaEE4RUhhTlJUNHhNMUZISmxyV0IyZVIvQ3kyS1pFTVlpY21YSU0y?=
 =?utf-8?B?K3dwQ2d5cWNIUTZBdWJ2T2FmZkZNVTVyN3FXYkMxaXEzcFpPZ2dDT01XTFh2?=
 =?utf-8?Q?C84TsZ9ZHJLl4V3A8ir4HNiD/Jv?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NXNkSW9oaS81R3RSaGl4eHpGNTNvVGRlVTFPY1V1Y28vUUFkQThObFNWYlds?=
 =?utf-8?B?MzI0dEhZVFg1NEJqN1BSQzc5djF4bzZLSnVnN08zeTFSUEpKcExTcVhDZTd6?=
 =?utf-8?B?cGVORm9sVnV1REZHeEdOU3EyQlUzUWZyaU05Mit3VVhtcmJXbjZJOXdSVXk2?=
 =?utf-8?B?VnNNSWNPSlhMUEo5SjdGVmlDMldET0hTSWRFR2FiakxYWVFRSFZZWnNsa0pv?=
 =?utf-8?B?MVJzMEEzYnl6WjZiT1M2bzErNFhPem96SC9xQVlmTzhub211K3U2VzlnMmQ3?=
 =?utf-8?B?ZWlGRTRKaHBvR2hUbVhtdjlSaGMxWHdINGNjemROU1Bzc3Bzb1hZM2ptbVNi?=
 =?utf-8?B?dGVGTnA4TlRNbzZ0ZnlSYTBlYjkrVERMRmRoRmhzMldvek5JdHV5a2dvWWNw?=
 =?utf-8?B?U3Z6aUl2VmloVmtuclZXUGhBcUZZMW90NlRDL21odUFtNjJ2c2g5Tklwd3NJ?=
 =?utf-8?B?dktaU1cwZFFnS3hsTmZ3OGg5Y3VSTnFscDhSMEMrK3VvSkRhV01TQUxKMTBT?=
 =?utf-8?B?TW9Va1FTbFYyK3hDbmhuUEg5MG9waUNjTE1JeUJFWmQvNGpVdWlKcWdRUWZa?=
 =?utf-8?B?OTJnU2svY2RjeVQ1cEtnMXZTdjdhWnkxWXFXQkNGVjBrQlVHZU9CbVVwMXc3?=
 =?utf-8?B?dGpwQmxQMmVsVDAzR1BrNzJreTFhQWxrSDZoaitBajNGQVJLcVpudElEZ2pF?=
 =?utf-8?B?aWM5MGREZ0JpWTIvcEEvaCtrMGZnMmV3Q0NsbGh1N2FOVmtjV0xsNHZKcVhJ?=
 =?utf-8?B?Tnh4Rk40MUxGaUY0aEF0UHRWMVdXYXVSc3B0RXI3WkNRbkdlcTdJbkxERWI5?=
 =?utf-8?B?amg4ZU9ObmtqRkpYUjFwVVM2WkNJeFBQQ0hCK2tnTEIrbThHZ0FaRmRLYlIz?=
 =?utf-8?B?dmRGRlE5T20yY3NOUnJhRGoxY083VzVmcUxBSE1LUTQrL1pTL1FpdVh0TEV1?=
 =?utf-8?B?U3NML3pCUDdIclI5T0pPcG5NNHRERjJEdndGYnJiTjRVSzNCRGNNMjR4bmdV?=
 =?utf-8?B?dFQyVTZBekxtbzVYb2ZmdVNKc3h2RjFsVTQxZDk1ekg0YTg0RVdxa1QyazhY?=
 =?utf-8?B?TWN0NXNMTG9IQTlCczZTZThqS1IxcmQyMyswOTJDbWxvbEk0QXRyanFVcmh3?=
 =?utf-8?B?Q2g0OG04MWxSWGxnVTdtWE9rYk42UVRSek1aQ0J3UWtzZDk3ZEVpeEVqNEU2?=
 =?utf-8?B?ZGE5Q2M1STE1M0xhWXV3SXVaZkFFN2xrTmp4bCswU2lFYWxCdCtwQmt4ZzRR?=
 =?utf-8?B?L2dpbnRtZHJCOU0xNXNTRVVNMFoxMVJCR3lOa1VReTY4ZEdSWWYrQkVFa2RZ?=
 =?utf-8?B?YnVaUDRvWlBDZGRxQkxjdG1pSXV0TUtzS2pGUUhhbVJSUkhqSTJ1dnRRNXRY?=
 =?utf-8?B?YkFLamlWRy9wL3Z0OHNuMWRPVzNBb2owd2M3aTJHS0JNbXNyTHNHNUd2SUpJ?=
 =?utf-8?B?b083Z1p6WXV4cVNaMnBlZVFoRG5YcExjRGNyZDBrbXVsbjNCdlFrZGYzemFT?=
 =?utf-8?B?anordnc1SUMwbXJuamhiWHcxV3pRRTBHQXFLYXBvbmJ2SDZDbHBUV3NPMXlk?=
 =?utf-8?B?TVFVallxeWNDaVlCa1lHTXAwOWJzZmx3LzdjMGQ2a3FxR2FoRXNKVitCK3c2?=
 =?utf-8?B?UVJYUU5OaG81R21MK2d4TTBQM0gzSjBzdCszZnhNS0Q5UU5DZVMxRk9DcmlU?=
 =?utf-8?B?MkRxNHZMcVMwWmFEWXRnazBGQm5ocmMyQzZkRXlYODhGWE1haThvT3FTb05R?=
 =?utf-8?B?VFBOd3hkZklKYWNaZkRma2krUkFTcnFBVUpMZ2ZuSHpPQTJXaEIrNEJjcFBz?=
 =?utf-8?B?QmZWLzZuYVl6OEpTMVBmOW16M3hJWW5CMUVUUUg5dmM1cStDK0haanlrNHZG?=
 =?utf-8?B?eHFCLzBTUXF3dXZQbjBVaEE4bDhZZjBnbHZ3U0hKTkZaMWszVzBZUzR1K2pZ?=
 =?utf-8?Q?ol7ZpJK8pg3NS6XFo3GSkZ/0hIRG0QpK?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a43881e-d1d9-4f84-35d7-08df67d42806
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 06:55:01.4508
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16165

> On Thu, 31 Dec 2026 14:56:05 +0000 Jiaming Fan wrote:
> > So, what do you think, Jakub?
>
> What's your role in this equation if I'm doing the thinking and LLM is
> writing the code?

My bad.

> My intuition is that taking the device fully down is the best option.
> Network Manager or systemd is more likely to bring it back up from
> fully closed than correctly guess from no carrier that reset is needed.

1. "state" should be DOWN. I think we agree on that.

2. Clearing UP as well doesn't help virtio_net today.
   Bringing it up doesn't rebuild the queues, so even if Network Manager tr=
ies,=20
   it will fail and the NIC stays dead. To change that we need to touch the=
 virtio
   core, which may be a bit too invasive.

3. On machines where nothing takes the NIC down before suspend (no Network =
Manager)
   I think UP should stay after a failed restore. Becasue:
   UP is what userspace asked for. `Documentation/networking/operstates.rst=
` says=20
   it "reflects whether the administrator wants to use the device for traff=
ic".=20
   I mean, if we do that, it could mislead users who don't know the virtio_=
net driver well:=20
   is there some scripts taking my NIC down?

   As long as up can't bring the NIC back, I'd rather leave it alone.
  =20
   Also, if the next restore works(as Rafael said), the NIC comes back by i=
tself, with=20
   its routes and addresses still there.

If you don't object, I'll go this way.

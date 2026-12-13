Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161301;
	b=KF3kSTODtgfb68/VaCxYWqlXRUU8fuhuc1Z84DJGiS8zSeCi0Ci9x4elJ1KQ2qNFfzQ6
	 Kn8x5w8ikcAjgt1NfLk+wfj3qAq/U9xhcXyyCR0UvpSkssewvftQcqI2mc5/ZTAB/+eu6
	 IDnf/1GFM0WRSry+18W6NPcjTl34eIYRL4Cr169RbDeoY1GN+mIdFknO7zX9Dbskxm/Hz
	 p2ZOQYScvoo4qG7Uf5X9REXdot1aZmpWCqMcczHLBGo48c0mLXtBTMYt3Tb0OU3TqlTEu
	 CQOPPcMusQDECJGM55ozjMkf88E1CDf8TYI8A0/nI5lXSPcD7WOoGKz8I73KoVMGs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YV0M5ibYIoEOa6HdqtVA27Nmhp5SQMUButYnR/xGz3A=;
	b=CxcPtZVweS4Gzs+O41Db03FEE0TSJEPfOTynfhe0ZatvvxkNgpK7HPLPXG0rGrs7Wcy5
	 gEjvXTaiV3Iv4Dv2Sju4glPS4vumVVoRkJVwVpaekk8kzdeHOb6bPh4/CLPflW2V2Av0e
	 YjxtXsadtDby95ZAlTj0V3P5g2oTTBzdXxyuMNaC/uccnlra/pql3ovgz8hscjVtGB5ZA
	 8CTdCiAYR8MLqJ8SqIOZpjP0vQLstU4pQS9Csw7HDFGgziuvIfJQkiw3WxXN7o5sX8e4+
	 LoGkr8IiZzAZ1E3YdRpi3eQ3sZoPEaGXONddJUpohID4MMDh2VABYpWqPOOO9pKTcGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzB6yJL6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7035606A327
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 11:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzB6yJL6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5741F00936;
	Sun, 13 Dec 2026 11:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161301;
	bh=YV0M5ibYIoEOa6HdqtVA27Nmhp5SQMUButYnR/xGz3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzB6yJL6teQExKRZCDe76z5SPb9jNNayp6f4QJZ4j84sPNO1NsbCmFYGGjwPKeKQZ
	 r8O0zKls5YBHuSZPCtd+xqHDJTvJW31mxnY6I4RTsQBK42nQmb57heYzLe8ACMiWsQ
	 d1PTW8tEH/4ELADCF+2gvqVavp2IKxtKLhcQCac9ZT5DuhFGrXB9I1T009BhSEsqbB
	 0R/CIcr6rFXHEDS/l0CaoG7xz9R2lOxH+adKDdHy2xVqh74bR3AlYhxhp6kN9ChI+x
	 ACRj6z4QvF7t2URh6bwBLZMabgJQDBCIzc+RimlxpaA12b1ITD2ymVtwyEaB3bhiDl
	 HI/uDa2eb+gUQ==
Message-ID: <sashiko-outbox-266692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/23] nitro_enclaves: Fix enclave release, command
 retries and the CPU pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:20 +0000

Sashiko has finished reviewing this 23-patch series:

- Patches 2-5, 8, 9, 11-17, 20, and 21: no issues found.
- Patch 6 ("nitro_enclaves: Retry a command the device asks us t..."): 7
  potential issues (5 Medium, 2 Low)
- Patch 7 ("nitro_enclaves: Stop sending commands to a broken de..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 10 ("nitro_enclaves: Wait for file operations before unbi..."):
  3 potential issues (3 Medium)
- Patch 18 ("nitro_enclaves: Free the CPU pool that ne_exit() doe..."):
  1 potential issue (1 High)
- Patch 19 ("nitro_enclaves: Build the boot-time CPU pool once th..."):
  3 potential issues (3 Low)
- Patch 22 ("nitro_enclaves: Index CPU pool cores by sibling mask"): 1
  potential issue (1 Low)
- Patch 23 ("nitro_enclaves: Time the wait for the device to turn..."):
  1 potential issue (1 Medium)
- Patch 1: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 6, 7, 10,
18, 19, 22, and 23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com

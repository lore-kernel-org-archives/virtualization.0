Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749028;
	b=Xvro9a+YDtY0jInH4H1kSNFFzmIynIPdAchrOgdP6eqDDxLqc9is/INZhrUllQehvuMH
	 MCJsAqPD52TNnvKaJ9LQnY1FtajX0fVpT7849Lcaoa9hX0jwUJXGXTRoCYfeNEBUP85pa
	 vOQ3MXE/zNayP9fjpoM6ygYy8Po0Pn2oKPXKyByyC/kYDZlWKVjmtdUMGlZ63TMinXU+o
	 xG3dHHbi55GmtkI3hCnPONMxd8/m4Zl7eBGBi7ayIhOi961xdObrCf7aP0NoK3F0mpqzp
	 hTjXrvaNCgfBpPVCSHlevOES1AkOR5Kirz6e/zqBIHAdTSIwa/LCaa3akur1NIjICnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
	b=pvO5cnnBr/Cg+7jMxKRXL6FQ6z2k6giWbuchVgZjscuqDiOa8izFye3kxoZDyQ1+mSre
	 yPfmnzMwG9mOhTbNJXh1woVt4NAO8AsOF+C209Ml0PsgRshRtrM5SlmqWcf4M5ABTvSMI
	 jLX9UIRn3rZ7Jgys1u1oQV9CVBRXwQU6483ccCIYMnu1rflKNv76TWYROKIr9dYLOE+kT
	 jXMRdCPkms8tS4UoNFKSf0b1IsOgYHlwoElwVd5YN47CHAeMdRFAdXusxfcyfc8pLd8Fs
	 lfZ+togjRIrimj0P1ml9no0su82kztgagiBv7I3iyDFShAFn9bfOQU5pgkMTvQh7pNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oZs0/hrM";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42E5606A683
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 20:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZs0/hrM
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1e1a25c75d3so1793784c88.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 12:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749027; x=1799353827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
        b=oZs0/hrMuTTdA75OP/u/WhWDrjGiRYeG4PrFkTOf0dfJA4NWjga5dnxEw76OQFMeAC
         C7qPnNpDJsuLVAgEHWxLvbNpMbT14B7/ss1fi63McWMmSVLu9/0EFf5LnQmb/VH6u4vW
         lb8fv7Wu3qQH2zcseVsRGZXKkc2tCob/wsawOuMJt3m/EFhapmUVDgagaQvrnK2r8/ty
         Tqkuj3iWkVdw632CQjoEIXGI9MS7vii8b4dHjcqOF4WBw4TLg1Vnwv6g27GZZq+0lKKv
         +BAxFA8AUELqcmrViQUS08o9nGfdiOZrbnnJAqT49q1CI1Wp6bs+PeOoYFj4NJ+B34vM
         KbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749027; x=1799353827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
        b=yJTk5033R371oTENLulZ746Wam7UgAqXQvSBKlTUr4RN4XL3elBge/I9JEOEvF3IOp
         LA5UwzdxQ1HXJCuw2HRfIUPMbmN/NoPBwjFLScYA3O5Kugdldy6h86KEjIzsLesKbo4b
         1DJV0d/KtRD4e0eaXDlBbNKQ12StdevRTsTkPk9kojNASHTfjVHjFjyXOq4TSIvAzK3+
         93ehvpDunHI7kMxjqT6mEUK1J+oXDoUHH/80l/TPSvjVNfyg8p7Nka21zCp01CWdvi9f
         LERYBfiD95jMSIjij3j2K5Oft0S1F9mekkPjLOwYUoxVkGQOF1SBjwVcIGBurOsFwGlm
         z3AA==
X-Forwarded-Encrypted: i=1; AL+hErFqmRgkZiZziuWIvefJBevZ57vOaXGdzIkbkHHH4qNs2QHC1SIVeiL3aSL8Ofn+0hLyzkHFxAMuW83i/Y/2eg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMUJOskcEtdFsnikOHiKuctHSu/ScJFLDOjGgQ8pWXlhLOkcSR
	sWmysXt6qiBlBtVnUO3WHVFMK8eLQdneDgNxEkgaTAWziYBamlNfXeoI
X-Gm-Gg: AZFdTZfGgRriPMkqiZaZBcCIspw2R2gDJ7IWUS4Kufq1WSs2iFq0EXFcCs5JL0ZzM46
	R/rpbfC/WHSpb90GR191LPVimb9dm9Is8Vau6rPpi/MNdZJJi318zB/SBz9Xac3j53X58hyn1WW
	iGgbpQ1XTYDngdZ2FfSUK60n4b6hFWlJKOVYrt7+Jy2vpVCweYAOD7BmEKVhFrd/wcFLEO/j0YC
	Tw6S9Atm+qhsIzmbKu4WTgVOICSZhM0KqyMl6Plv7p9BIiCeOwnEZwZc3mXqpYZ0waRxfOkkgAX
	OQEYk1+5vg1j+h/Mmib2nv+U6l309jvQznmSf19v0c7goHJdExn2z3RQNPbvytjvg0UglEWob0Y
	qqvXl2LMV7NgXxuE8U0fBsph01+4GtAF8M9k5d8ZDBBBwSq2+EFkDBEuaWmkT3iBUigJZx3mbnk
	4lXqk6QzMx80FdRfgATMtzkTtaNWile7FWS1nzFhEAos+5e1BYHlBoe+7T9Bxu3zGZnocUslxwR
	17iNpznmd1dkRgBmlKOF6T+zV4MxIorJYIUKVqrtXMoLkzO1kvRywlAuP+aMnqXeaz7yoS3A3ey
	Ao+Uz5Gx7SJileexEnnuTcNjxdL1v8XSM5U=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:21d7:4140 with SMTP id a92af1059eb24-1c9b893cfadmr28180507c88.28.1798749026784;
        Thu, 31 Dec 2026 12:30:26 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm110632061c88.6.2026.12.31.12.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Alvaro Karsz <alvaro.karsz@solid-run.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] vdpa: solidrun: free virtqueues before unregister
Date: Fri,  1 Jan 2027 04:30:21 +0800
Message-ID: <20261231203021.3227293-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

snet_vdpa_remove_vf() calls vdpa_unregister_device() before
snet_free_vqs().  The vDPA device release frees the containing struct snet,
so the subsequent snet_free_vqs() dereferences freed memory.

Free the virtqueues while snet is still alive, then unregister the vDPA
device.

Fixes: 51a8f9d7f587 ("virtio: vdpa: new SolidNET DPU driver.")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vdpa/solidrun/snet_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/solidrun/snet_main.c b/drivers/vdpa/solidrun/snet_main.c
index 3e2cea1..afe1ab7 100644
--- a/drivers/vdpa/solidrun/snet_main.c
+++ b/drivers/vdpa/solidrun/snet_main.c
@@ -1104,8 +1104,8 @@ static void snet_vdpa_remove_vf(struct pci_dev *pdev)
 	struct snet *snet = pci_get_drvdata(pdev);
 	struct psnet *psnet = snet->psnet;
 
-	vdpa_unregister_device(&snet->vdpa);
 	snet_free_vqs(snet);
+	vdpa_unregister_device(&snet->vdpa);
 	/* If IRQs are allocated from the VF, we should free the IRQs */
 	if (!PSNET_FLAG_ON(psnet, SNET_CFG_FLAG_IRQ_PF))
 		pci_free_irq_vectors(pdev);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

